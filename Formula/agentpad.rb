class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.5/agentpad_0.6.5_darwin_arm64.tar.gz"
      sha256 "ea78cb68ed4e28d730a5cfef786d76c883dc9179d71130acde4ba6ac98163125"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.5/agentpad_0.6.5_darwin_amd64.tar.gz"
      sha256 "6f758a81855612a09ab324f2f1c61a41df0a99db2f7763754deb5d7171453c86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.5/agentpad_0.6.5_linux_arm64.tar.gz"
      sha256 "250a16789ec7dfeb33339d21b41008f832b105c2a2cfd4f5c28c215433ed8d74"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.5/agentpad_0.6.5_linux_amd64.tar.gz"
      sha256 "def60039ce991c7ea4404a88304dcab9236ba31885bcba96927e160d0d9622de"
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
    assert_match "agentpad v0.6.5", shell_output("#{bin}/agentpad --version")
  end
end
