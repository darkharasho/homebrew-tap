class Valet < Formula
  desc "Headless browser daemon for AI agents"
  homepage "https://github.com/darkharasho/valet"
  url "https://github.com/darkharasho/valet/releases/download/v0.6.1/valet-0.6.1-x86_64-linux.tar.gz"
  version "0.6.1"
  sha256 "ee8c7e7376dc9b50fea074a3e75662b7ad1d4ef022a318f3fda1606f5ed1c97d"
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
