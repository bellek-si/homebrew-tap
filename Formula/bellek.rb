class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.10.0/bellek-darwin-arm64.tar.gz"
      sha256 "656e7eeb24e5b80382d75fbf3a1dcccc2956ce1fde674aff2ae752e9f8a6325e"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.10.0/bellek-darwin-amd64.tar.gz"
      sha256 "44550cda96c416db1c75bec0e71ecaed2cf76cb64239adc9de6ab4c627f73535"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.10.0", shell_output("#{bin}/bellek version").strip
  end
end
