require "yaml"

REQUIRED_SECTIONS = ["When to use it", "Inputs", "Prompt", "Example", "Verification"].freeze

def check_entry(path, errors)
  text = File.read(path)
  frontmatter, body = text.match(/\A---\r?\n(.*?)\r?\n---\r?\n(.*)\z/m)&.captures
  unless frontmatter
    errors << "#{path}: missing YAML front matter"
    return
  end

  metadata = YAML.safe_load(frontmatter)
  unless metadata.is_a?(Hash)
    errors << "#{path}: expected a YAML mapping"
    return
  end

  %w[title description category language].each do |key|
    value = metadata[key]
    errors << "#{path}: #{key} must be a non-empty string" unless value.is_a?(String) && !value.strip.empty?
  end

  %w[tags tools].each do |key|
    values = metadata[key]
    unless values.is_a?(Array) && values.all? { |value| value.is_a?(String) && !value.strip.empty? }
      errors << "#{path}: #{key} must be a list of strings"
    end
  end

  unless %w[example verified].include?(metadata["status"])
    errors << "#{path}: status must be example or verified"
  end

  REQUIRED_SECTIONS.each do |heading|
    errors << "#{path}: missing section #{heading}" unless body.lines.any? { |line| line.rstrip == "## #{heading}" }
  end

  unless body.match?(/^## Prompt\r?\n\s*```text\r?\n[^\r\n]/)
    errors << "#{path}: expected a copy-ready text block under Prompt"
  end
rescue Psych::Exception => error
  errors << "#{path}: #{error.message}"
end

Dir.chdir(File.expand_path("..", __dir__))

errors = []
entries = Dir.glob("prompts/**/*.md").sort
errors << "prompts/: expected at least one entry" if entries.empty?

entries.each do |path|
  unless path.match?(%r{\Aprompts/[a-z0-9]+(?:-[a-z0-9]+)*\.md\z})
    errors << "#{path}: use a lowercase, hyphenated filename directly under prompts/"
  end
  check_entry(path, errors)
end
check_entry("templates/prompt.md", errors)

readme_links = File.read("README.md").scan(/\]\((prompts\/[^)]+\.md)\)/).flatten
if readme_links.sort != entries
  errors << "README.md: link to each prompt exactly once"
end

abort errors.join("\n") unless errors.empty?

puts "Verified #{entries.length} catalog entries and the prompt template."
