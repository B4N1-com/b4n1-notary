# frozen_string_literal: true

# b4n1-notary SDK — authorship integrity and sealing.
#
# Thin Ruby wrapper around the b4n1-notary binary. The engine is fetched from
# the versioned GitHub release, verified by SHA-256 and cached.
# Override: B4N1_NOTARY_BIN=/path/to/b4n1-notary (legacy B4N1NOTARY_BIN_PATH)
require "open3"
require_relative "resolver"

module B4N1Notary
  SDK_VERSION = "0.2.5"

  # Ordered: the FIRST pattern that matches RUBY_PLATFORM wins.

  Result = Struct.new(:exit_code, :stdout, :stderr) do
    def ok?
      exit_code.zero?
    end
  end

  # Ruta del motor: B4N1_NOTARY_BIN (o el alias B4N1NOTARY_BIN_PATH) o el asset
  # del release, verificado y cacheado. Sin bin/ empotrado ni adivinar por PATH.
  def self.binary
    B4n1NotaryResolver.binary_path
  end

  class Client
    def initialize(binary_path = nil)
      @binary = binary_path || B4N1Notary.binary
      raise "b4n1-notary binary not found. Set B4N1_NOTARY_BIN." unless @binary
    end

    def stamp(path = ".", identity: nil)
      args = ["stamp", "--path", path]
      args += ["--identity", identity] if identity
      run(*args)
    end

    def verify(path, proof)
      run("verify", "--path", path, "--proof", proof)
    end

    def verify_ots(path, proof, check_calendar: false, header: nil)
      args = ["verify-ots", "--path", path, "--proof", proof]
      args << "--check-calendar" if check_calendar
      args += ["--header", header] if header
      run(*args)
    end

    def history(path = ".")
      run("history", "--path", path)
    end

    def license(action = nil, key: nil, json: false)
      args = ["license"]
      args << action if action
      args << key if key
      args << "--json" if json
      run(*args)
    end

    private

    def run(*args)
      stdout, stderr, status = Open3.capture3(@binary, *args)
      Result.new(status.exitstatus || -1, stdout, stderr)
    end
  end
end
