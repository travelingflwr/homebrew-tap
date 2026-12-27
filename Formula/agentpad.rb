class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.11.0/agentpad_0.11.0_darwin_arm64.tar.gz"
      sha256 "04bb7fd95a29be3dab31c52333de45ef85256f25038b8f53305bb7d3d551226a"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.11.0/agentpad_0.11.0_darwin_amd64.tar.gz"
      sha256 "4c73f93f5822db322da7185529a7f708722b885802c73369a195f99f79ba56e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.11.0/agentpad_0.11.0_linux_arm64.tar.gz"
      sha256 "56aeca5132226e169212797628ad11fe99b2ba9125f11021613a054a8828608d"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.11.0/agentpad_0.11.0_linux_amd64.tar.gz"
      sha256 "b750b7553797a37329dd4cfaf05a5624a286983a9388f5d748851958ab42874a"
    end
  end

  def install
    bin.install "agentpad", "agentpad-engine"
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
    assert_match "agentpad v0.11.0", shell_output("#{bin}/agentpad --version")
  end
end
