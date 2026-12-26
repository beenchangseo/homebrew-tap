class Galpi < Formula
  desc "MCP server that gives coding agents the structure of a codebase"
  homepage "https://github.com/beenchangseo/galpi"
  version "0.3.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.3/galpi-aarch64-apple-darwin.tar.gz"
      sha256 "6f8d7521fbb385f20f0c5a22187715823b448e649c9fd5092ba96107a63c1903"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.3/galpi-x86_64-apple-darwin.tar.gz"
      sha256 "c4fe5dcc304934a114affee459c59ac11d2b9f841ae116b1e45e2ce534c16c6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.3/galpi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "239f6750ca66361c0ef2d9b5d8cf752dcd2833ba55fb2dfb17ea4049d82af4e4"
    end
    on_intel do
      url "https://github.com/beenchangseo/galpi/releases/download/v0.3.3/galpi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7139266a0c8dd8b76df4a7856baaaa74197af3ffe1bf5e214efa5049425ff15b"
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
