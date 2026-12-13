class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.11.0/bellek-darwin-arm64.tar.gz"
      sha256 "04d5ccdf0476aa585801c4c94b1cce0532006ec80a117323d8914bea22d3c847"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.11.0/bellek-darwin-amd64.tar.gz"
      sha256 "9a808a4b19d88694cc91cdc7327289198aebefddecb5fdcc708925e3a232131c"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.11.0", shell_output("#{bin}/bellek version").strip
  end
end
