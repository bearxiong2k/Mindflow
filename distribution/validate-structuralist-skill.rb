#!/usr/bin/env ruby

require "fileutils"
require "pathname"
require "yaml"

sync_mode = ARGV == ["--sync"]
abort "usage: #{$PROGRAM_NAME} [--sync]" unless ARGV.empty? || sync_mode

project_root = Pathname.new(__dir__).parent
skill_root = project_root.join("skills/structuralist")
agy_skill_root = project_root.join("skills/antigravity/structuralist")
entry = skill_root.join("SKILL.md")

ANTIGRAVITY_FRONTMATTER = <<~YAML.freeze
  ---
  name: structuralist
  description: Explicit-only—read ONLY when the user explicitly names Structuralist or $structuralist.
  ---
YAML

abort "missing #{entry}" unless entry.file?

text = entry.read
match = text.match(/\A---\s*\n(.*?)\n---\s*\n/m)
abort "SKILL.md must begin with YAML frontmatter" unless match

frontmatter = YAML.safe_load(match[1], permitted_classes: [], aliases: false)
abort "skill name must be structuralist" unless frontmatter["name"] == "structuralist"
description = frontmatter["description"]
abort "skill description is missing" unless description.is_a?(String) && !description.strip.empty?
body = match.post_match

expected_references = %w[
  documentation-practice.md
  mindflow-operations.md
  structural-lenses.md
  trim-practice.md
].sort
reference_root = skill_root.join("references")
actual_references = reference_root.glob("**/*").select(&:file?).map do |path|
  path.relative_path_from(reference_root).to_s
end.sort
abort "unexpected reference set: #{actual_references.join(", ")}" unless actual_references == expected_references

expected_package_files = (
  ["SKILL.md", "agents/openai.yaml"] +
  expected_references.map { |ref| "references/#{ref}" }
).sort
actual_package_files = skill_root.glob("**/*", File::FNM_DOTMATCH).select(&:file?).map do |path|
  path.relative_path_from(skill_root).to_s
end.sort
abort "unexpected package files: #{actual_package_files.join(", ")}" unless actual_package_files == expected_package_files

if sync_mode
  FileUtils.rm_rf(agy_skill_root)
  FileUtils.mkdir_p(agy_skill_root.join("references"))
  agy_skill_root.join("SKILL.md").write("#{ANTIGRAVITY_FRONTMATTER}\n#{body.sub(/\A\n+/, "")}")
  expected_references.each do |ref|
    FileUtils.cp(reference_root.join(ref), agy_skill_root.join("references", ref))
  end
end

expected_agy_files = (["SKILL.md"] + expected_references.map { |ref| "references/#{ref}" }).sort
abort "missing #{agy_skill_root}; run #{$PROGRAM_NAME} --sync" unless agy_skill_root.directory?
actual_agy_files = agy_skill_root.glob("**/*", File::FNM_DOTMATCH).select(&:file?).map do |path|
  path.relative_path_from(agy_skill_root).to_s
end.sort
abort "unexpected Antigravity variant files: #{actual_agy_files.join(", ")}" unless actual_agy_files == expected_agy_files

expected_agy_entry = "#{ANTIGRAVITY_FRONTMATTER}\n#{body.sub(/\A\n+/, "")}"
unless agy_skill_root.join("SKILL.md").read == expected_agy_entry
  abort "Antigravity SKILL.md is out of sync; run #{$PROGRAM_NAME} --sync"
end
expected_references.each do |ref|
  unless agy_skill_root.join("references", ref).binread == reference_root.join(ref).binread
    abort "Antigravity reference #{ref} is out of sync; run #{$PROGRAM_NAME} --sync"
  end
end

[skill_root, agy_skill_root].each do |root|
  source_named_files = root.glob("**/*", File::FNM_DOTMATCH).select do |path|
    path.file? && path.binread.match?(/flow[- ]?ir/i)
  end
  abort "runtime package contains source-specific Flow-IR knowledge: #{source_named_files.join(", ")}" unless source_named_files.empty?
end

def slugify(heading)
  heading.strip.downcase.gsub(/[^\w\s-]/, "").gsub(/\s+/, "-")
end

broken = []
([entry] + reference_root.glob("**/*.md")).each do |source|
  source.read.scan(/\[[^\]]*\]\(([^)]+)\)/).flatten.each do |raw|
    next if raw.match?(%r{\A(?:https?://|mailto:)})

    target, fragment = raw.split("#", 2)
    resolved = target.empty? ? source : source.parent.join(target).cleanpath
    unless resolved.file? && resolved.to_s.start_with?("#{skill_root}/")
      broken << "#{source.relative_path_from(skill_root)}: #{raw}"
      next
    end
    next if fragment.nil? || fragment.empty?

    anchors = resolved.read.lines.grep(/\A#+\s+/).map do |line|
      slugify(line.sub(/\A#+\s+/, ""))
    end
    unless anchors.include?(fragment)
      broken << "#{source.relative_path_from(skill_root)}: #{raw} (missing ##{fragment})"
    end
  end
end
abort "broken or external package links: #{broken.join(", ")}" unless broken.empty?

metadata_path = skill_root.join("agents/openai.yaml")
metadata = YAML.safe_load(metadata_path.read, permitted_classes: [], aliases: false)
interface = metadata.fetch("interface")
short_description = interface.fetch("short_description")
abort "short_description must be 25-64 characters" unless (25..64).cover?(short_description.length)
abort "default_prompt must name $structuralist" unless interface.fetch("default_prompt").include?("$structuralist")
policy = metadata.fetch("policy")
abort "Structuralist must remain explicit-only" unless policy["allow_implicit_invocation"] == false

tokens = skill_root.glob("**/*", File::FNM_DOTMATCH).select(&:file?).flat_map do |path|
  path.read.scan(/\{\{[A-Z_]+\}\}/)
end.uniq.sort
abort "unfinished template tokens: #{tokens.join(", ")}" unless tokens.empty?

puts "Structuralist skill package and Antigravity variant are structurally valid"
