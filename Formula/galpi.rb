class Galpi < Formula
  desc "MCP server that gives coding agents the structure of a codebase"
  homepage "https://github.com/beenchangseo/galpi"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.0/galpi-aarch64-apple-darwin.tar.gz"
      sha256 "477b1ccc54ce4531a8a4924ac70a1f09222406d924e48ecac8e2c0c69dfb666c"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.0/galpi-x86_64-apple-darwin.tar.gz"
      sha256 "98a607d96f30ab0b53d04c67d15a66c64096335db2586558fd0046de2afa9cd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.0/galpi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7eaf06cebd9156f874caf334ecc38c80967f0d6d59e8e3ade4dbedd99176d5c2"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.0/galpi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5cbd7fbb8c60c0d3ec4aaa79d27801205321cff1b4e88e71be3f7b7918cbd7fe"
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
