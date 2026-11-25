class Bellek < Formula
  desc "Shared memory for Claude Code sessions: hooks, MCP bridge and CLI"
  homepage "https://bellek.si"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/bellek-si/bellek/releases/download/v0.6.1/bellek-darwin-arm64.tar.gz"
      sha256 "b252fee841fb00147bb0a414859c6867cf07d9350ecbb2956755bd51cebe051e"
    end
    on_intel do
      url "https://github.com/bellek-si/bellek/releases/download/v0.6.1/bellek-darwin-amd64.tar.gz"
      sha256 "d44ddb283759318e1aa0cbcdacf5d80bd6164c30fb23b00454c242df754a0424"
    end
  end

  def install
    bin.install "bellek"
  end

  test do
    assert_equal "v0.6.1", shell_output("#{bin}/bellek version").strip
  end
end
