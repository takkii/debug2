# frozen_string_literal: true

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require_relative 'lib/debug/version'
require 'grouse'

Gem::Specification.new do |spec|
  spec.name          = "debug"
  spec.version       = DEBUGGER__::VERSION
  spec.authors       = ["Takayuki Kamiyama"]
  spec.email         = ["postmaster@pieceofshop@sakura.ne.jp"]

  spec.summary       = %q{Debugging functionality for Ruby}
  spec.description   = %q{Debugging functionality for Ruby. This is completely rewritten debug.rb which was contained by the ancient Ruby versions.}
  spec.homepage      = "https://github.com/takkii"
  spec.licenses      = ["Ruby", "BSD-2-Clause"]
  spec.required_ruby_version = ['>= 3.0']
  spec.required_rubygems_version = '~> 3.6.9' if spec.respond_to? gem_version
  spec.metadata["changelog_uri"] = "#{spec.homepage}/releases/tag/v#{spec.version}"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject do |f|
      (f == __FILE__) || f.match(%r{\A(?:(?:bin|test|spec|features)/|\.(?:git|travis|circleci)|appveyor)})
    end
  end
  spec.files = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(mini_test|mini_unit)/}) }
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
  spec.extensions    = ['ext/debug/extconf.rb']
end
