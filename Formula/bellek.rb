class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.8.0/bellek-darwin-arm64.tar.gz"
      sha256 "37ccf017cdb87e152e1bbbb3fd8d098a5a3f54a052d0f62b608a57a6987a540d"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.8.0/bellek-darwin-amd64.tar.gz"
      sha256 "21ea50fa636f359cc866970985ebb0db0ae485ac6d82c4224b0e925f5c435ad0"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.8.0", shell_output("#{bin}/bellek version").strip
  end
end
