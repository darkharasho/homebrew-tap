class Valet < Formula
  desc "Headless browser daemon for AI agents"
  homepage "https://github.com/darkharasho/valet"
  url "https://github.com/darkharasho/valet/releases/download/v0.7.0/valet-0.7.0-x86_64-linux.tar.gz"
  version "0.7.0"
  sha256 "522ee61829162c29d3f87ff30eba20db73ae833f1b0b11988cb2d97523430d82"
  license "MIT"

  depends_on :linux

  def install
    bin.install "valet"
  end

  def caveats
    <<~TEXT
      Run `valet setup` to install the browser Valet uses and check what its
      features need. `valet setup --claude` also registers Valet with Claude Code.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valet --version")
  end
end
