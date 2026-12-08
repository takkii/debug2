# frozen_string_literal: true

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require_relative 'lib/debug/version'
require 'grouse'

Gem::Specification.new do |s|
  # s.name          = "debug2"
  # rubygems.rb:265:in 'Gem.find_spec_for_exe':
  # can't find gem debug (>= 0.a) with executable rdbg (Gem::GemNotFoundException)
  s.name          = "debug"
  s.version       = DEBUGGER__::VERSION
  s.authors       = ["Takayuki Kamiyama"]
  s.email         = ["postmaster@pieceofshop.sakura.ne.jp"]

  s.summary       = %q{Debugging functionality for rdbg/nvim-dap.}
  s.description   = %q{Debugging functionality for rdbg/nvim-dap, Derivative Version.}
  s.homepage      = "https://github.com/takkii"
  s.licenses      = ["Vim"]
  s.required_ruby_version = ['>= 3.0']
  s.required_rubygems_version = '~> 3.6.9' if s.respond_to? gem_version
  s.extra_rdoc_files = [
    "LICENSE.txt",
  ]
  s.metadata["github_repo"] = "https://github.com/takkii/debug2"
  s.files = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(mini_test|mini_unit)/}) }
  s.executables = s.files.grep(%r{^bin/}) { |f| File.basename(f) }
  s.require_paths = ["lib"]
  s.extensions    = ['ext/debug/extconf.rb']
end
