class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.1/agentpad_0.10.1_darwin_arm64.tar.gz"
      sha256 "29c63764f0d4be747a021a11da82a96e946fe80ff6ba5ca82a0b1d4ddc826c0e"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.1/agentpad_0.10.1_darwin_amd64.tar.gz"
      sha256 "46823f44ad1ccd3deb0f5e321edce4a8a5b3cfb933706c773887e291a89b2479"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.1/agentpad_0.10.1_linux_arm64.tar.gz"
      sha256 "016a5202219da6015de689db0c3ec8678b7bdb161aa9a1a1f7d2809b3513efee"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.1/agentpad_0.10.1_linux_amd64.tar.gz"
      sha256 "696d101bc2c264f26f0108d72c9c39357ef57aa0c5cc113fa69049f53e359eaf"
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
    assert_match "agentpad v0.10.1", shell_output("#{bin}/agentpad --version")
  end
end
