#!/usr/bin/env ruby
# encoding: utf-8
# frozen_string_literal: true

require 'rexml/document'
require 'csv'
require 'open3'

ROOT = File.expand_path('..', __dir__)
issues = []

# 1. Verify all 13 required CSV files and exact row counts (7 core/combined + 5 per-proof standalone + 1 RH bridges)
csv_expectations = [
  ['data/SVH_PWZ_DLMF_Verified_Certificates.csv', 19],
  ['data/SVH_Foundations_vs_Synthesis_Benchmark_Ledger.csv', 10],
  ['data/SVH_Ecosystem_Theorem_Census.csv', 14],
  ['what-improved/Foundations_to_Synthesis_Upgrade_Summary.csv', 6],
  ['where-the-conjecture-stands/beal_conjecture_status_ledger.csv', 14],
  ['AMS_MCOM_Beal_Conjecture_Unified_Synthesis/MANIFEST_All_Synthesis_Artifacts.csv', 18],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/SVH_Classical_to_Frontier_Bridge_Certificates.csv', 10],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/SVH_Proof01_AMGM_Eisenstein_Szpiro_Certificates.csv', 4],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/SVH_Proof02_EOQ_Newsvendor_Frey_j_Certificates.csv', 9],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/SVH_Proof03_SL2Z_Newsvendor_Planck_Certificates.csv', 9],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/SVH_Proof04_Cardano_3F2_and_Vieta_Clock_Certificates.csv', 14],
  ['17-USC-102b-Laws-to-Diophantine-Frontiers/05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/SVH_Proof05_Simpson_Zeta4_and_Eisenstein_Certificates.csv', 10],
  ['Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/SVH_RH_Argand_Clock_SL2Z_Certificates.csv', 31]
]
csv_expectations.each do |rel_csv, expected_rows|
  full = File.join(ROOT, rel_csv)
  if File.exist?(full)
    rows = CSV.read(full, headers: true)
    issues << "#{rel_csv}: expected #{expected_rows} rows, got #{rows.length}" unless rows.length == expected_rows
  else
    issues << "Missing #{rel_csv}"
  end
end

# 2. Verify Zenodo, GitHub citation metadata, Lean 4 kernel modules, combined + 5 standalone publication bundles exist
standalone_tex_files = [
  '17-USC-102b-Laws-to-Diophantine-Frontiers/01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/SL2Z_Newsvendor_Littles_Law_Planck_Duality.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1.tex'
]
[
  'CITATION.cff',
  '.zenodo.json',
  'lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean',
  'lean4/SvhUnified/AtlasAndTextbookLaws.lean',
  'lean4/SvhUnified/ClassicalToFrontierBridges.lean',
  'lean4/SvhUnified/RiemannHypothesisClockBridges.lean',
  'lean4/SvhUnified/AXIOM_AUDIT_LOG.txt',
  'AMS_MCOM_Beal_Conjecture_Unified_Synthesis/SVH_Beal_Conjecture_Unified_Synthesis_AMS_MCOM.pdf',
  'AMS_MCOM_Beal_Conjecture_Unified_Synthesis/SVH_Beal_Conjecture_Unified_Synthesis_AMS_MCOM.tex',
  'AMS_MCOM_Beal_Conjecture_Unified_Synthesis/SVH_Beal_Conjecture_Unified_Synthesis_AMS_MCOM_Source.tar.gz',
  'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.pdf',
  'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex',
  'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/SVH_Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/Classical_Laws_to_Beal_and_Zeta_Bridges.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/Classical_Laws_to_Beal_and_Zeta_Bridges.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/SVH_Classical_Laws_to_Beal_and_Zeta_Bridges_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/SVH_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/SVH_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/SL2Z_Newsvendor_Littles_Law_Planck_Duality.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/SVH_SL2Z_Newsvendor_Littles_Law_Planck_Duality_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/SVH_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity_Source.tar.gz',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1.pdf',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/SVH_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1_Source.tar.gz'
].concat(standalone_tex_files).each do |meta|
  issues << "Missing required verification/archival file #{meta}" unless File.exist?(File.join(ROOT, meta))
end

# 3. Live execution check of the exact-Rational PWZ/DLMF Ruby engine & Classical-to-Frontier Bridges verifier
engine_path = File.join(ROOT, 'scripts', 'svh_pwz_dlmf_engine.rb')
if File.exist?(engine_path)
  out, err, status = Open3.capture3('/usr/bin/ruby', '-EUTF-8', engine_path)
  unless status.success? && out.include?('ALL 19 SYMBOLIC & ANALYTIC CERTIFICATES PASSED')
    issues << "PWZ/DLMF engine check failed (exit=#{status.exitstatus}): #{err.strip}"
  end
else
  issues << 'Missing scripts/svh_pwz_dlmf_engine.rb'
end

bridges_path = File.join(ROOT, '17-USC-102b-Laws-to-Diophantine-Frontiers', 'verify_classical_frontier_bridges.rb')
if File.exist?(bridges_path)
  out, err, status = Open3.capture3('/usr/bin/ruby', '-EUTF-8', bridges_path)
  unless status.success? && out.include?('ALL 10 CLASSICAL-TO-FRONTIER BRIDGE CERTIFICATES & 2 SVGS VERIFIED')
    issues << "Classical-to-Frontier Bridges verifier failed (exit=#{status.exitstatus}): #{err.strip}"
  end
else
  issues << 'Missing 17-USC-102b-Laws-to-Diophantine-Frontiers/verify_classical_frontier_bridges.rb'
end

rh_path = File.join(ROOT, 'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges', 'verify_rh_argand_clock_bridges.rb')
if File.exist?(rh_path)
  out, err, status = Open3.capture3('/usr/bin/ruby', '-EUTF-8', rh_path)
  unless status.success? && out.include?('RH BRIDGE VERIFIER PASSED: 31/31 CERTIFICATES & 2 BOLD SVGS VERIFIED')
    issues << "RH Bridges verifier failed (exit=#{status.exitstatus}): #{err.strip}"
  end
else
  issues << 'Missing Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/verify_rh_argand_clock_bridges.rb'
end

# 4. Validate all 20 SVG figures (11 core + 2 combined + 5 dedicated standalone + 2 RH bridges: REXML + zero '!' + Rule 20 ASCII math + Rule 22 stale names)
svg_files = (
  Dir.glob(File.join(ROOT, 'figures', '*.svg')) +
  Dir.glob(File.join(ROOT, '17-USC-102b-Laws-to-Diophantine-Frontiers', 'figures', '*.svg')) +
  Dir.glob(File.join(ROOT, '17-USC-102b-Laws-to-Diophantine-Frontiers', '*', 'figures', '*.svg')) +
  Dir.glob(File.join(ROOT, 'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges', 'figures', '*.svg'))
).sort
issues << "Expected 20 SVG files, got #{svg_files.length}" unless svg_files.length == 20

ASCII_MATH_BANNED = [
  /theta\^|theta\+/i,
  /Gamma\(/,
  /delta_p/,
  /\bgamma in Z\b/,
  /10\^[0-9]/,
  /\b2\^[nN]\b/,
  /\bk\^2\b/,
  /\br\^4\b/,
  /\bt\^6\b/,
  /\bA\^3\/B\^4\b/,
  /\bX_ns\+|\bX_s\+/,
  /\bW_6\b/,
  /\bC0_max\b/,
  /\bDelta_F\b/,
  /\bsum\(b\)/,
  /\|<a b>\|/,
  /\s->\s|\s=>\s|\s<=\s|\s>=\s/
].freeze

STALE_NAMING_PATTERNS = [
  /svh-unified-synthesis-pwz-dlmf-beal-argand-v2/,
  /consolidated-v2-dossier/,
  /\brevisions\//,
  /build_v2_atlas/,
  /SVH_v1_vs_v2/,
  /v1_to_v2/,
  /main_v2\.tex/,
  /main_consolidated_v2\.tex/,
  /research-paper-bridges/,
  /ams-submission-dossier/,
  /Beal_Hypergeometric_Mathlib4/,
  /\bAnalyses\s+0[1-6]\b|\bAnalysis\s+0[1-6]\b|\banalyses\//i,
  /(?<![A-Za-z0-9_])[Vv][12](?![A-Za-z0-9_])/
].freeze

svg_files.each do |svg|
  raw = File.read(svg, encoding: 'UTF-8')
  begin
    doc = REXML::Document.new(raw)
    doc.elements.each('//text') do |el|
      full_txt = el.texts.map(&:value).join + el.elements.map { |c| c.text.to_s }.join
      if full_txt.include?('!')
        issues << "#{File.basename(svg)}: text contains exclamation point: #{full_txt}"
      end
      ASCII_MATH_BANNED.each do |pat|
        if full_txt.match?(pat)
          issues << "#{File.basename(svg)}: raw ASCII math (#{pat.source}) in text: #{full_txt}"
        end
      end
      STALE_NAMING_PATTERNS.each do |pat|
        if full_txt.match?(pat)
          issues << "#{File.basename(svg)}: stale v1/v2 or old-path label (#{pat.source}): #{full_txt}"
        end
      end
    end
  rescue => e
    issues << "#{File.basename(svg)}: XML parse error: #{e.message}"
  end
end

# 5. Audit all 28 Markdown files across 22 strict GitHub MathJax + SVH style + naming rules
md_files = (
  Dir.glob(File.join(ROOT, '*.md')) +
  Dir.glob(File.join(ROOT, 'chapters', '*.md')) +
  Dir.glob(File.join(ROOT, 'what-improved', '*.md')) +
  Dir.glob(File.join(ROOT, 'where-the-conjecture-stands', '*.md')) +
  Dir.glob(File.join(ROOT, 'AMS_MCOM_Beal_Conjecture_Unified_Synthesis', '*.md')) +
  Dir.glob(File.join(ROOT, '17-USC-102b-Laws-to-Diophantine-Frontiers', '*.md')) +
  Dir.glob(File.join(ROOT, '17-USC-102b-Laws-to-Diophantine-Frontiers', '*', '*.md')) +
  Dir.glob(File.join(ROOT, 'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges', '*.md'))
).sort
issues << "Expected 28 Markdown files, got #{md_files.length}" unless md_files.length == 28

md_files.each do |path|
  rel = path.sub("#{ROOT}/", '')
  content = File.read(path, encoding: 'UTF-8')
  lines = content.lines

  # Ignore escaped \$ when counting math spans
  clean_for_count = content.gsub('\\$', '')
  inline_count = clean_for_count.scan(/(?<!\$)\$(?!\$)(?:`[^`]+`|[^$\n]+?)(?<!\$)\$(?!\$)/).length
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

    # Rule 22: Zero stale v1/v2 edition tags or old folder/file paths
    STALE_NAMING_PATTERNS.each do |pat|
      if line.match?(pat)
        issues << "#{rel}:#{ln}: stale v1/v2 or old-path reference (#{pat.source}): #{stripped[0, 120]}"
      end
    end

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
      if line.match?(/\\[!,;:\{\}]/)
        issues << "#{rel}:#{ln}: disallowed CommonMark-stripped escape (\\!, \\,, \\;, \\:, \\{, \\}) in display math"
      end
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

    # Ignore image markdown lines ![alt](...) and escaped currency \$
    line_no_images = line.gsub(/!\[[^\]]*\]\([^)]*\)/, '').gsub('\\$', 'USD')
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

    # Rules 8-12 & 21: Inline math hygiene checks
    bt_math_spans.each do |expr|
      issues << "#{rel}:#{ln}: use ^{\\ast} instead of ^* in inline math: #{expr}" if expr.include?('^*')
      issues << "#{rel}:#{ln}: raw < or > inside inline math: #{expr}" if expr.match?(/(?<![\\a-zA-Z])[<>](?!=)/)
      if expr.match?(/\\[!,;:\{\}]/)
        issues << "#{rel}:#{ln}: disallowed punctuation escape in inline math: #{expr}"
      end
    end
    line_no_code.scan(/(?<!\$)\$([^$\n]+?)\$(?!\$)/) do |m|
      expr = m[0]
      issues << "#{rel}:#{ln}: use ^{\\ast} instead of ^* in inline math: #{expr}" if expr.include?('^*')
      issues << "#{rel}:#{ln}: raw < or > inside inline math: #{expr}" if expr.match?(/(?<![\\a-zA-Z])[<>](?!=)/)
      if expr.match?(/\\[!,;:\{\}]/)
        issues << "#{rel}:#{ln}: disallowed CommonMark-stripped escape in inline math: #{expr}"
      end
    end

    # Rule 13: No )$ ) / $–$ / word-$ glitches
    issues << "#{rel}:#{ln}: adjacent )$ ) pattern" if line_no_images.include?(')$)')
    issues << "#{rel}:#{ln}: adjacent $–$ or $-$ pattern" if line_no_code.match?(/\$[–—-]\$/)
    issues << "#{rel}:#{ln}: hyphen directly before $ (word-$)" if line_no_code.match?(/[A-Za-z]-\$(?!`)/)

    # Rules 14 & 16: No $ inside markdown links + verify local links exist
    line_no_images.scan(/\[([^\]]+)\]\(([^)]+)\)/) do |ltxt, lurl|
      issues << "#{rel}:#{ln}: math $ inside link text: [#{ltxt}]" if ltxt.include?('$')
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

    # Rule 18: Forbid *...* italics wrapping inline math $...$
    line_no_bold = line_no_code.gsub(/\*\*[^*\n]+?\*\*/, '')
    line_no_bold.scan(/(?<!\*)\*([^*\n]+?)\*(?!\*)/) do |m|
      if m[0].include?('$') || m[0].include?('@@BTMATH')
        issues << "#{rel}:#{ln}: italic *...* wraps inline math (GitHub skips MathJax inside <em>)"
      end
    end

    # Rule 19 & Rule 23: GFM table row hygiene (forbid raw \{ / \} and unescaped | inside math/code in table rows)
    if stripped.start_with?('|')
      line_no_code.scan(/(?<!\$)\$([^$\n]+?)\$(?!\$)/) do |m|
        if m[0].include?('\{') || m[0].include?('\}')
          issues << "#{rel}:#{ln}: raw \\{ or \\} in standard $...$ inside table row (use $`\\lbrace ... \\rbrace`$)"
        end
        if m[0].match?(/(?<!\\)\|/)
          issues << "#{rel}:#{ln}: unescaped | inside math in GFM table row (use \\lvert ... \\rvert): #{m[0]}"
        end
      end
      bt_math_spans.each do |expr|
        if expr.match?(/(?<!\\)\|/)
          issues << "#{rel}:#{ln}: unescaped | inside $`...`$ math in GFM table row (use \\lvert ... \\rvert): #{expr}"
        end
      end
      line_no_images.scan(/`([^`]+)`/) do |m|
        if m[0].match?(/(?<!\\)\|/)
          issues << "#{rel}:#{ln}: unescaped | inside backtick code span in GFM table row (splits GFM column): #{m[0]}"
        end
      end
    end
  end
end

# 6. Rule 22 check on all 13 CSVs + all 8 TeX files
(csv_expectations.map(&:first) + [
  'AMS_MCOM_Beal_Conjecture_Unified_Synthesis/SVH_Beal_Conjecture_Unified_Synthesis_AMS_MCOM.tex',
  '17-USC-102b-Laws-to-Diophantine-Frontiers/Classical_Laws_to_Beal_and_Zeta_Bridges.tex',
  'Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex'
] + standalone_tex_files).each do |rel|
  full = File.join(ROOT, rel)
  next unless File.file?(full)
  File.read(full, encoding: 'UTF-8').lines.each_with_index do |line, idx|
    STALE_NAMING_PATTERNS.each do |pat|
      if line.match?(pat)
        issues << "#{rel}:#{idx + 1}: stale v1/v2 or old-path reference (#{pat.source}): #{line.strip[0, 120]}"
      end
    end
  end
end

if issues.empty?
  puts "AUDIT PASSED (23/23 RULES): 0 issues across #{md_files.length} Markdown files, #{svg_files.length} typeset bold SVGs, #{csv_expectations.length} CSVs, CITATION.cff/.zenodo.json, and 19/19 live PWZ/DLMF certificates."
  exit 0
else
  warn "AUDIT FAILED (#{issues.length} issues):"
  issues.each { |i| warn "  - #{i}" }
  exit 1
end
