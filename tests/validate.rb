require 'yaml'
require 'tmpdir'
require 'fileutils'

ROOT = File.expand_path('..', __dir__)
Dir.chdir(ROOT)

def metadata(file)
  front = File.read(file).match(/\A---\n(.+?)\n---\n/m)
  abort "Missing frontmatter in #{file}" unless front
  data = YAML.safe_load(front[1])
  abort "Invalid name in #{file}" unless data['name'] == 'codebase-health'
  description = data['description']
  abort "Invalid description in #{file}" unless description.is_a?(String) &&
    description.strip.size.between?(1, 1024)
  data
end

def links(root)
  files = Dir.glob("#{root}/**/*.md")
  files.each do |file|
    File.read(file).scan(/\]\(([^)]+)\)/).flatten.each do |link|
      next if link.start_with?('https://')
      target = File.expand_path(link, File.dirname(file))
      abort "Broken link in #{file}: #{link}" unless
        target.start_with?(File.expand_path(root) + '/') && File.file?(target)
    end
  end
end

source = metadata('SKILL.md')
abort 'Unexpected portable metadata' unless source.keys.sort == %w[description name]
links('.')
references = Dir.glob('references/**/*.md')
abort 'Missing profiles' unless references.size == 6
references.each do |path|
  abort "Unreachable reference #{path}" unless File.read('SKILL.md').include?("](#{path})")
end

recipes = File.read('README.md').scan(/^```sh\n(dest=.*?)^```$/m).flatten
abort 'Expected two installation recipes' unless recipes.size == 2
Dir.mktmpdir do |home|
  recipes.each do |recipe|
    abort 'Install failed' unless system({'HOME' => home}, 'sh', '-ec', recipe)
  end
  codex = "#{home}/.agents/skills/codebase-health"
  claude = "#{home}/.claude/skills/codebase-health"
  [codex, claude].each do |root|
    links(root)
    references.each do |path|
      abort "Modified #{path}" unless FileUtils.compare_file(path, "#{root}/#{path}")
    end
  end
  abort 'Codex metadata changed' unless metadata("#{codex}/SKILL.md") == source
  policy = YAML.safe_load(File.read("#{codex}/agents/openai.yaml"))
  abort 'Codex automatic invocation enabled' unless policy.dig('policy', 'allow_implicit_invocation') == false
  abort 'Claude metadata invalid' unless metadata("#{claude}/SKILL.md") ==
    source.merge('disable-model-invocation' => true)
end
puts 'Metadata, local links and both installations passed'
