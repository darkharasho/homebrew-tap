class Valet < Formula
  desc "Headless browser daemon for AI agents"
  homepage "https://github.com/darkharasho/valet"
  url "https://github.com/darkharasho/valet/releases/download/v0.6.2/valet-0.6.2-x86_64-linux.tar.gz"
  version "0.6.2"
  sha256 "3e595da52c87803e771319f0a4702df8d5b142fe5c11c296c56b7b407e0417b4"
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
