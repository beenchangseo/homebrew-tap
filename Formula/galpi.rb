class Galpi < Formula
  desc "MCP server that gives coding agents the structure of a codebase"
  homepage "https://github.com/beenchangseo/galpi"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.2/galpi-aarch64-apple-darwin.tar.gz"
      sha256 "770ddc11f5f5403b2cad398e041e33735b1a7f6fc5e0e2f1faac6c91752a12ca"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.2/galpi-x86_64-apple-darwin.tar.gz"
      sha256 "9b6c798d897db8b2479806d3c02c5464f0adf1841855879ac09574b5e928f47a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.2/galpi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b02c41a597454b2c728dfacd11421c17ee1582b16bb69c7ee16509bf1d32df2"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.2/galpi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d94119d2e637d21a8a36f4782e9b341ddced2962f540f35379b280a5a09eca88"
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
