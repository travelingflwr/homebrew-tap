class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.1/agentpad_0.5.1_darwin_arm64.tar.gz"
      sha256 "8fd7c86639e0f08e51ad927bfc7e8747cfed2249af83ae0db5ec80df96edd903"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.1/agentpad_0.5.1_darwin_amd64.tar.gz"
      sha256 "1002d93943b409ced5ca6d2c12e9df96b747c4de95f71272670082954a00aef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.1/agentpad_0.5.1_linux_arm64.tar.gz"
      sha256 "8fcd55e9a57b56161e96a8c10d6315483516872ad7a3cd109b5d448263bf0157"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.1/agentpad_0.5.1_linux_amd64.tar.gz"
      sha256 "5d6c9f905abf231bb46d6c31bfac4f84286f8e9f77ee5b4dee19f514b405d4cd"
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
    assert_match "agentpad v0.5.1", shell_output("#{bin}/agentpad --version")
  end
end
