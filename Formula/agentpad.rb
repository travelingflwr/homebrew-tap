class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.0/agentpad_0.10.0_darwin_arm64.tar.gz"
      sha256 "b1f69fad06ccc1d6207dd5a3caccb19373bef254c6f4a2352b4b3df212b3a089"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.0/agentpad_0.10.0_darwin_amd64.tar.gz"
      sha256 "1b46c3deaf2a4f512b4ab29eefb7e7b42d1ab31281aaa37c030ff0c9d651dc6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.0/agentpad_0.10.0_linux_arm64.tar.gz"
      sha256 "df62b941c6e5330ed730e7fd059395a15322d1818cb4c057e9f37191556b9f32"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.0/agentpad_0.10.0_linux_amd64.tar.gz"
      sha256 "f9580abaa7be06ef6d6449c540873dc9ea6b772107d9cde1bc4fb8b01a2feeb0"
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
    assert_match "agentpad v0.10.0", shell_output("#{bin}/agentpad --version")
  end
end
