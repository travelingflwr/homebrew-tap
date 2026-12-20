class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.8.0/agentpad_0.8.0_darwin_arm64.tar.gz"
      sha256 "fb62bb0042b89629339237bc5c60881af7f29ed408d01c7bd3108d10fe1da867"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.8.0/agentpad_0.8.0_darwin_amd64.tar.gz"
      sha256 "7ce3336e3fd2405eedff74fd8fc9c8e01a6242bbdf242057e8ff776270fd9ce3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.8.0/agentpad_0.8.0_linux_arm64.tar.gz"
      sha256 "4cc0cd2a8996abc5513d05476de5c01a422d005985680fa4731b4dc38b33368b"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.8.0/agentpad_0.8.0_linux_amd64.tar.gz"
      sha256 "98fdb0b39ec1f53082489f0d612ae77ab13b00d5282b49568093cca011f702eb"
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
    assert_match "agentpad v0.8.0", shell_output("#{bin}/agentpad --version")
  end
end
