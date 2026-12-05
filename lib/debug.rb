# frozen_string_literal: true

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require 'bmi'
require 'persona'
require_relative './debug/version'

class DebugCore
  def self.run
    if ENV['RUBY_DEBUG_LAZY']
      require_relative 'debug/prelude'
    else
      require_relative 'debug/session'
      return unless defined?(DEBUGGER__)
      DEBUGGER__::start no_sigint_hook: true, nonstop: true
    end
  end
end

one = ARGV[0]

begin
  if one.nil?
    DebugCore.run
  else
    encoding_style
    puts <<-EOF

#{DEBUGGER__::VERSION}: rdbg_prelease_version

    EOF
  end
rescue Exception => e
  puts "#{e.backtrace}"
  Persona.new.gun
  tanraku_exit
ensure
  GC.auto_compact
end

__END__