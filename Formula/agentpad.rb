class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.2/agentpad_0.10.2_darwin_arm64.tar.gz"
      sha256 "f41f8edae64be0ff73a961996af1623be90119cc958747084b6c462b38c758d1"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.2/agentpad_0.10.2_darwin_amd64.tar.gz"
      sha256 "eb1770f6a18328eab0bf47799478012aeacddda88142ae50b2cb13d048005475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.2/agentpad_0.10.2_linux_arm64.tar.gz"
      sha256 "7eb26db416dd705fbade32178309f7e01f97af07be7765eb41a066184cbbae8b"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.10.2/agentpad_0.10.2_linux_amd64.tar.gz"
      sha256 "aefcfb73abd40dca69ab3db29b87752da539baa4a110d961e7f585c431ecb09f"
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
    assert_match "agentpad v0.10.2", shell_output("#{bin}/agentpad --version")
  end
end
