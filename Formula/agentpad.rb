class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.4/agentpad_0.6.4_darwin_arm64.tar.gz"
      sha256 "862f5f981a453839a2071f78f92d515c59fdc2c2e9f75494eb29e3a7272889b6"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.4/agentpad_0.6.4_darwin_amd64.tar.gz"
      sha256 "5eaf3f81d63bf014d3e327724579d7427a77ed9dda010db51a30c97a0965dcb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.4/agentpad_0.6.4_linux_arm64.tar.gz"
      sha256 "1b5af273b8e4eaa23f7fa8ea5ff3877ba6ef71aefb7cc7479e0fd01e028981a8"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.4/agentpad_0.6.4_linux_amd64.tar.gz"
      sha256 "e0203bf12492fcad251563600badbe6d3e0608f88ad54aca82c94bf732f876bc"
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
    assert_match "agentpad v0.6.4", shell_output("#{bin}/agentpad --version")
  end
end
