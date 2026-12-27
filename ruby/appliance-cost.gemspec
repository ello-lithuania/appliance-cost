# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "appliance-cost"
  spec.version = "1.0.0"
  spec.summary = "Energy use and running cost of an electric appliance"
  spec.authors = ["Justas Arbatauskis"]
  spec.homepage = "https://buiciai.lt/"
  spec.license = "MIT"
  spec.metadata = { "source_code_uri" => "https://github.com/ello-lithuania/appliance-cost" }
  spec.required_ruby_version = ">= 2.7"
  spec.files = Dir.chdir(__dir__) { Dir["lib/**/*.rb", "README.md", "LICENSE"] }
end
