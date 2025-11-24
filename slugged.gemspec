require_relative "lib/slugged/version"

Gem::Specification.new do |spec|
  spec.name          = "slugged"
  spec.version       = Slugged::VERSION
  spec.authors       = ["StepWyz"]
  spec.email         = ["hello@stepwyz.com"]

  spec.summary       = "A Rails concern for adding dynamic slug-based method lookups to ActiveRecord models"
  spec.description   = "Slugged provides a clean way to find ActiveRecord records by slug using dynamic method calls. Call Model.slug_name instead of Model.find_by(slug: 'slug_name')."
  spec.homepage      = "https://github.com/stepwyz/slugged"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir["lib/**/*", "LICENSE", "README.md"]
  spec.require_paths = ["lib"]

  # Runtime dependencies
  spec.add_dependency "activerecord", ">= 7.0"
  spec.add_dependency "activesupport", ">= 7.0"

  # Development dependencies
  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "sqlite3", "~> 2.1"
  spec.add_development_dependency "rake", "~> 13.0"
end

