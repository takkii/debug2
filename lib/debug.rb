# frozen_string_literal: true

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require 'persona'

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

begin
  DebugCore.run
rescue Exception => e
  puts "#{e.backtrace}"
  Persona.new.gun
  tanraku_exit
ensure
  GC.auto_compact
end

__END__