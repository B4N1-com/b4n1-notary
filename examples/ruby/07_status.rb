# frozen_string_literal: true
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
out = `#{BIN} status 2>&1`.strip
puts "status: #{out[0, 120]}"
puts "OK"
