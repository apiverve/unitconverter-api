# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_unitconverter"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Unit Converter API - Ruby Client"
  spec.description   = "Unit Converter converts values between 200 units across 24 measures, from length, mass and volume to speed, pressure, data size, energy and electrical units. Pass a numeric value with source and target units (codes such as lb or km/h, or everyday names such as pounds, mph or °F) to get the converted result and unit abbreviations. On paid plans, precision sets the decimal places and conversions=true adds the value in every unit of the same measure."
  spec.homepage      = "https://apiverve.com/marketplace/unitconverter?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/unitconverter-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/unitconverter"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
