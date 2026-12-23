class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.12.0/bellek-darwin-arm64.tar.gz"
      sha256 "68a87ca24b26ecca39ddf66faac8660c5edfcb180871bc7b06d97d99e68d776c"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.12.0/bellek-darwin-amd64.tar.gz"
      sha256 "26b7d2f51930613383ae4570acb3824d13111ed5b7f5fc946598b3daf78ea1af"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.12.0", shell_output("#{bin}/bellek version").strip
  end
end
