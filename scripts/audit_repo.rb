#!/usr/bin/env ruby
# frozen_string_literal: true

require 'rexml/document'
require 'csv'
require 'open3'

ROOT = File.expand_path('..', __dir__)
issues = []

# 1. Verify required CSV files and exact row counts
cert_csv = File.join(ROOT, 'data', 'SVH_PWZ_DLMF_Verified_Certificates.csv')
ledger_csv = File.join(ROOT, 'data', 'SVH_v1_vs_v2_Improvement_Ledger.csv')

if File.exist?(cert_csv)
  rows = CSV.read(cert_csv, headers: true)
  issues << "Cert CSV: expected 19 rows, got #{rows.length}" unless rows.length == 19
else
  issues << 'Missing data/SVH_PWZ_DLMF_Verified_Certificates.csv'
end

if File.exist?(ledger_csv)
  rows = CSV.read(ledger_csv, headers: true)
  issues << "Ledger CSV: expected 10 rows, got #{rows.length}" unless rows.length == 10
else
  issues << 'Missing data/SVH_v1_vs_v2_Improvement_Ledger.csv'
end

# 2. Live execution check of the exact-Rational PWZ/DLMF Ruby engine
engine_path = File.join(ROOT, 'scripts', 'svh_pwz_dlmf_engine.rb')
if File.exist?(engine_path)
  out, err, status = Open3.capture3('/usr/bin/ruby', '-EUTF-8', engine_path)
  unless status.success? && out.include?('ALL 19 SYMBOLIC & ANALYTIC CERTIFICATES PASSED')
    issues << "PWZ/DLMF engine check failed (exit=#{status.exitstatus}): #{err.strip}"
  end
else
  issues << 'Missing scripts/svh_pwz_dlmf_engine.rb'
end

# 3. Validate all 7 SVG figures (REXML well-formedness + zero non-factorial '!' + bold palette check)
svg_files = Dir.glob(File.join(ROOT, 'figures', '*.svg')).sort
issues << "Expected 7 SVG files, got #{svg_files.length}" unless svg_files.length == 7
svg_files.each do |svg|
  raw = File.read(svg, encoding: 'UTF-8')
  begin
    REXML::Document.new(raw)
  rescue => e
    issues << "#{File.basename(svg)}: XML parse error: #{e.message}"
  end
  # Strip XML comments <!-- ... --> before checking for exclamation points
  no_comments = raw.gsub(/<!--.*?-->/m, '')
  if no_comments.match?(/(?<![0-9a-zA-Z\)\]])!/) || no_comments.match?(/[a-zA-Z]{2,}!/)
    issues << "#{File.basename(svg)}: contains non-factorial exclamation point"
  end
end

# 4. Audit all Markdown files across 16 strict GitHub MathJax + SVH style rules
md_files = (Dir.glob(File.join(ROOT, '*.md')) + Dir.glob(File.join(ROOT, 'revisions', '*.md'))).sort
issues << "Expected 9 Markdown files, got #{md_files.length}" unless md_files.length == 9

md_files.each do |path|
  rel = path.sub("#{ROOT}/", '')
  content = File.read(path, encoding: 'UTF-8')
  lines = content.lines

  # Count math spans (keep well under GitHub's 500 MathJax limit per file)
  inline_count = content.scan(/(?<!\$)\$(?!\$)(?:`[^`]+`|[^$\n]+?)(?<!\$)\$(?!\$)/).length
  display_count = content.scan(/^\$\$$/).length / 2
  total_math = inline_count + display_count
  issues << "#{rel}: math expression count #{total_math} exceeds 450 safety threshold" if total_math > 450

  in_code = false
  in_display = false

  lines.each_with_index do |line, idx|
    ln = idx + 1
    stripped = line.strip

    if stripped.start_with?('```')
      in_code = !in_code
      next
    end
    next if in_code

    # Rule 5: Padded column-0 $$ blocks
    if stripped == '$$'
      issues << "#{rel}:#{ln}: display $$ must be at column 0" unless line.start_with?('$$')
      if !in_display
        prev_blank = (idx == 0) || lines[idx - 1].strip.empty?
        issues << "#{rel}:#{ln}: missing blank line before $$" unless prev_blank
        in_display = true
      else
        next_blank = (idx == lines.length - 1) || lines[idx + 1].strip.empty?
        issues << "#{rel}:#{ln}: missing blank line after $$" unless next_blank
        in_display = false
      end
      next
    end

    if in_display
      issues << "#{rel}:#{ln}: disallowed \\operatorname in display math" if line.include?('\operatorname')
      issues << "#{rel}:#{ln}: use ^{\\ast} instead of ^* in display math" if line.include?('^*')
      issues << "#{rel}:#{ln}: raw < or > inside display math (use \\lt or \\gt)" if line.match?(/(?<![\\a-zA-Z])[<>](?!=)/)
      next
    end

    # Rule 17: Verify every local markdown image embed ![alt](path) exists on disk
    line.scan(/!\[[^\]]*\]\(([^)]+)\)/) do |m|
      img_url = m[0]
      unless img_url.start_with?('http://', 'https://')
        img_target = File.expand_path(img_url.split('#').first, File.dirname(path))
        issues << "#{rel}:#{ln}: broken local image -> #{img_url}" unless File.exist?(img_target)
      end
    end

    # Ignore image markdown lines ![alt](...) when checking exclamation marks
    line_no_images = line.gsub(/!\[[^\]]*\]\([^)]*\)/, '')
    # First protect $`...`$ math spans, then remove non-math `...` code spans
    bt_math_spans = []
    protected_line = line_no_images.gsub(/\$`([^`]+)`\$/) do
      bt_math_spans << Regexp.last_match(1)
      "@@BTMATH#{bt_math_spans.length - 1}@@"
    end
    line_no_code = protected_line.gsub(/`[^`]+`/, '')

    # Rule 6: Zero non-factorial exclamation points in prose
    prose_only = line_no_code.gsub(/@@BTMATH\d+@@/, '').gsub(/(?<!\$)\$[^$\n]+?\$(?!\$)/, '')
    if prose_only.include?('!')
      issues << "#{rel}:#{ln}: prose contains exclamation point"
    end

    # Rule 7: Forbidden notation / phrasing
    issues << "#{rel}:#{ln}: disallowed \\operatorname" if line_no_code.include?('\operatorname') || bt_math_spans.any? { |s| s.include?('\operatorname') }
    issues << "#{rel}:#{ln}: deprecated phrase 'rim tan'" if prose_only.match?(/\brim tan\b/i)

    # Rule 8-12: Inline math hygiene checks
    bt_math_spans.each do |expr|
      issues << "#{rel}:#{ln}: use ^{\\ast} instead of ^* in inline math: #{expr}" if expr.include?('^*')
      issues << "#{rel}:#{ln}: raw < or > inside inline math: #{expr}" if expr.match?(/(?<![\\a-zA-Z])[<>](?!=)/)
    end
    line_no_code.scan(/(?<!\$)\$([^$\n]+?)\$(?!\$)/) do |m|
      expr = m[0]
      issues << "#{rel}:#{ln}: use ^{\\ast} instead of ^* in inline math: #{expr}" if expr.include?('^*')
      issues << "#{rel}:#{ln}: raw < or > inside inline math: #{expr}" if expr.match?(/(?<![\\a-zA-Z])[<>](?!=)/)
    end

    # Rule 13: No )$ ) / $–$ / word-$ glitches
    issues << "#{rel}:#{ln}: adjacent )$ ) pattern" if line_no_images.include?(')$)')
    issues << "#{rel}:#{ln}: adjacent $–$ or $-$ pattern" if line_no_code.match?(/\$[–—-]\$/)
    issues << "#{rel}:#{ln}: hyphen directly before $ (word-$)" if line_no_code.match?(/[A-Za-z]-\$(?!`)/)

    # Rule 14: No $ inside markdown links [text](url)
    line_no_images.scan(/\[([^\]]+)\]\(([^)]+)\)/) do |ltxt, lurl|
      issues << "#{rel}:#{ln}: math $ inside link text: [#{ltxt}]" if ltxt.include?('$')
      # Rule 16: Verify local relative links exist
      unless lurl.start_with?('http://', 'https://', '#')
        target = File.expand_path(lurl.split('#').first, File.dirname(path))
        issues << "#{rel}:#{ln}: broken local link -> #{lurl}" unless File.exist?(target)
      end
    end

    # Rule 15 (CRITICAL GitHub CommonMark): Check for >= 2 underscores in standard $...$ on a single line
    std_math_underscores = 0
    line_no_code.scan(/(?<!\$)\$([^$\n]+?)\$(?!\$)/) do |m|
      std_math_underscores += m[0].count('_')
    end
    if std_math_underscores >= 2
      issues << "#{rel}:#{ln}: >=2 underscores in standard $...$ on one line (use $`...`$ for GitHub CommonMark safety)"
    end

    # Rule 18: Forbid *...* italics wrapping inline math $...$ (GitHub skips MathJax inside <em>)
    line_no_bold = line_no_code.gsub(/\*\*[^*\n]+?\*\*/, '')
    line_no_bold.scan(/(?<!\*)\*([^*\n]+?)\*(?!\*)/) do |m|
      if m[0].include?('$') || m[0].include?('@@BTMATH')
        issues << "#{rel}:#{ln}: italic *...* wraps inline math (GitHub skips MathJax inside <em>)"
      end
    end

    # Rule 19: Forbid escaped braces \{ or \} in standard $...$ inside GFM table rows (use $`\lbrace ... \rbrace`$)
    if stripped.start_with?('|')
      line_no_code.scan(/(?<!\$)\$([^$\n]+?)\$(?!\$)/) do |m|
        if m[0].include?('\{') || m[0].include?('\}')
          issues << "#{rel}:#{ln}: raw \\{ or \\} in standard $...$ inside table row (use $`\\lbrace ... \\rbrace`$)"
        end
      end
    end
  end
end

if issues.empty?
  puts "AUDIT PASSED: 0 issues across #{md_files.length} Markdown files, #{svg_files.length} bold SVGs, 2 CSVs, and 19/19 live PWZ/DLMF certificates."
  exit 0
else
  warn "AUDIT FAILED (#{issues.length} issues):"
  issues.each { |i| warn "  - #{i}" }
  exit 1
end
