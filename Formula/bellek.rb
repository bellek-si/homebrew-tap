class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.13.0/bellek-darwin-arm64.tar.gz"
      sha256 "c4538985c4008e4cfe76fa8d5791e72cb066b931cd2ab8848e1f72cce563737f"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.13.0/bellek-darwin-amd64.tar.gz"
      sha256 "ad014ec7ea99970800e696cd586c6918ece5b4d6fa04a43695f4faca5a689d92"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.13.0", shell_output("#{bin}/bellek version").strip
  end
end
