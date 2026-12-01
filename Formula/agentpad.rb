class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.4.0/agentpad_0.4.0_darwin_arm64.tar.gz"
      sha256 "af37eaa3811d942d8a3f20230ef3d6a30b66c68d0b83519d7a3ade059a543a37"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.4.0/agentpad_0.4.0_darwin_amd64.tar.gz"
      sha256 "7bfeb38ac7073a23eafdca023d2e7effcad7d9bfc8acd6d59aea6b12d7508516"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.4.0/agentpad_0.4.0_linux_arm64.tar.gz"
      sha256 "61589b1fde9a50cee7ac8172e068ff08ee212516ef59cf5d8c57cbbc3ece7250"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.4.0/agentpad_0.4.0_linux_amd64.tar.gz"
      sha256 "33fd857f6fc0bedef23d56c6525c087c40d7a8899bd439deb5af942ee7e94db0"
    end
  end

  def install
    bin.install "agentpad"
  end

  def caveats
    <<~EOS
      Add the agentpad hooks to Claude Code (backs up settings.json first):
        agentpad install
      Take them out again with: agentpad uninstall
      ★ Like it? A star helps others find it: https://github.com/travelingflwr/agentpad
    EOS
  end

  test do
    assert_match "agentpad v0.4.0", shell_output("#{bin}/agentpad --version")
  end
end
