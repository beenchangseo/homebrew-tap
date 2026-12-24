class Galpi < Formula
  desc "MCP server that gives coding agents the structure of a codebase"
  homepage "https://github.com/beenchangseo/galpi"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.1/galpi-aarch64-apple-darwin.tar.gz"
      sha256 "454ed0800002e60ededd547d4a840314f15ab76b7747d19a01616214be0820b2"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.1/galpi-x86_64-apple-darwin.tar.gz"
      sha256 "da8e42edbbd61c5f7a1b95a9d3cfc0bbf915db085597d6038e0e29d70e0a7966"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.1/galpi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d69ac8704dba8b3981add896af15377e2610b9596de384985199869146f1bf08"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.1/galpi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16ab4c2a1d0ff1db1c0bc9074779512d5a6f110fe39cff4220213d1cd85478cd"
    end
  end

  def install
    bin.install "galpi"
  end

  def caveats
    "Run `galpi install` in a Git worktree to register the server with the agents on this machine."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/galpi --version")
  end
end
