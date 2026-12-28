class Valet < Formula
  desc "Headless browser daemon for AI agents"
  homepage "https://github.com/darkharasho/valet"
  url "https://github.com/darkharasho/valet/releases/download/v0.6.3/valet-0.6.3-x86_64-linux.tar.gz"
  version "0.6.3"
  sha256 "87ee5c13c5cbec6b61d609ffe7495e39e62b8cc2b7608d5c943372d5dbb27098"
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
