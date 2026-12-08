class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.9.0/bellek-darwin-arm64.tar.gz"
      sha256 "ff9a075a5a3872ae2de63588d782e5236cab5ac1889bfd940605dbe82de6042a"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.9.0/bellek-darwin-amd64.tar.gz"
      sha256 "b0313dc34536408e30ef67b65e428a8bf0644ad3a1fc5a65bd720dba3e949253"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.9.0", shell_output("#{bin}/bellek version").strip
  end
end
