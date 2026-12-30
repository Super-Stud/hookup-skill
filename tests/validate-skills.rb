require 'yaml'

root = File.expand_path('..', __dir__)
entries = Dir.glob(File.join(root, 'skills', '*', 'SKILL.md')).sort
abort 'No skills found' if entries.empty?
names = entries.map do |file|
  text = File.read(file, encoding: 'UTF-8')
  header = text.match(/\A---\s*\n(.*?)^---\s*$/m) or abort "Missing frontmatter: #{file}"
  data = YAML.safe_load(header[1], filename: file)
  name = data.fetch('name')
  description = data.fetch('description')
  unless name == File.basename(File.dirname(file)) && name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && name.size <= 64
    abort "Invalid skill name: #{file}"
  end
  abort "Invalid description: #{file}" unless description.is_a?(String) && description.strip.size.between?(1, 1024)

  text.scan(%r{`((?:references|assets)/[^`]+\.md)`}).flatten.each do |link|
    abort "Missing reference #{link}: #{file}" unless File.file?(File.join(File.dirname(file), link))
  end
  name
end
abort 'Duplicate skill names' unless names.uniq == names

router = File.read(File.join(root, 'skills', 'hookup', 'SKILL.md'), encoding: 'UTF-8')
routes = router.lines.filter_map { |line| line[/\| `(hookup-[a-z0-9-]+)` \|\s*$/, 1] }.sort
abort 'Router and installed leaf skills differ' unless routes == (names - ['hookup']).sort
puts "Validated #{names.size} skill entrypoints and router targets."
