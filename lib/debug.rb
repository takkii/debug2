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
    MyError; Isora; Zarigani; Atorantis
    DebugCore.run
  else
    encoding_style
    puts <<-EOF
#{DEBUGGER__::VERSION}: rdbg2_version
    EOF
  end
rescue Exception => e
  puts "#{e.backtrace}"
  Persona.new.gun
  tanraku_execute
ensure
  GC.auto_compact
end

__END__