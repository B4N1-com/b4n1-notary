# frozen_string_literal: true

# b4n1-notary: seal one directory and read the Merkle root. Offline.

require "tmpdir"
require_relative "../../sdks/ruby/lib/b4n1notary"

Dir.mktmpdir("b4n1notary-ruby-") do |root|
  File.write(File.join(root, "document.txt"), "b4n1-notary example\n")

  result = B4N1Notary::Client.new.stamp(root)
  raise "stamp failed (exit #{result.exit_code}): #{result.stderr}" unless result.ok?
  raise "no Merkle root in the answer: #{result.stdout}" unless result.stdout.include?("Merkle root:")

  puts "b4n1-notary #{B4N1Notary::SDK_VERSION} stamp OK"
end
