class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.3/agentpad_0.6.3_darwin_arm64.tar.gz"
      sha256 "b804ea72fcf6e3c88bb9caa66293c7a2f810b80ef9485e6a3da19bcb036016ee"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.3/agentpad_0.6.3_darwin_amd64.tar.gz"
      sha256 "ba7e57a57c68ab581124d51f0c94730ca167db8bb1191aa2692f0f9943098241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.3/agentpad_0.6.3_linux_arm64.tar.gz"
      sha256 "e3b0979a5e922ef43ed36fd66f70978dcd3fbfe7441a0fb32e6a052cfd96cc0c"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.3/agentpad_0.6.3_linux_amd64.tar.gz"
      sha256 "f1698deadda23c9576420f7e7e4ecdecfb2b504e9cf07bba384d27e1c55908af"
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
    assert_match "agentpad v0.6.3", shell_output("#{bin}/agentpad --version")
  end
end
