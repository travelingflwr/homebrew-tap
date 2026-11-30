class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.1.0/agentpad_0.1.0_darwin_arm64.tar.gz"
      sha256 "a248cd15a781a4ee56c311e198304551e2cfe6e0041dcbf73ba25c9a2f1bc4be"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.1.0/agentpad_0.1.0_darwin_amd64.tar.gz"
      sha256 "f9fcfdd0b9459cf687db696f07c7b7bbfe77ba8f137d11f66d00838a039e17e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.1.0/agentpad_0.1.0_linux_arm64.tar.gz"
      sha256 "217c558f36ceafd8d7b73ac5dd1a99d71455cbf4680b515080f03c56350ada86"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.1.0/agentpad_0.1.0_linux_amd64.tar.gz"
      sha256 "0e77b4cfcaaf1cdc588ea3d4ef0aab14c1b27142bca2767510777497fa3dc3a2"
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
    assert_match "agentpad v0.1.0", shell_output("#{bin}/agentpad --version")
  end
end
