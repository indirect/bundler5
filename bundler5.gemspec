# frozen_string_literal: true

require_relative "lib/bundler5/version"

Gem::Specification.new do |spec|
  spec.name = "bundler5"
  spec.version = Bundler5::VERSION
  spec.authors = ["André Arko"]
  spec.email = ["andre@arko.net"]

  spec.summary = "Bundler 5"
  spec.description = "Bundler, a dependency manager for gems"
  spec.homepage = "https://github.com/indirect/bundler5"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/indirect/bundler5"
  spec.metadata["changelog_uri"] = "https://github.com/indirect/bundler5/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rspec spec/ .github/ .standard.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"
end
