class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.7.0/bellek-darwin-arm64.tar.gz"
      sha256 "51167c5498ac0989a239d9c4ba79d4a008fdcbf4f9ce95a4cfdc3befdb7ea5b2"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.7.0/bellek-darwin-amd64.tar.gz"
      sha256 "643531579778b9f97f56f6bd7cdd620ee1637808513ce1043e74a45a18c13171"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.7.0", shell_output("#{bin}/bellek version").strip
  end
end
