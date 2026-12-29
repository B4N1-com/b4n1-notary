# frozen_string_literal: true
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
out = `#{BIN} --version 2>&1`.strip
puts "version: #{out}"
raise "empty" if out.empty?
puts "OK"
