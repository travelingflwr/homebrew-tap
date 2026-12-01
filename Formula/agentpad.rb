class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.0/agentpad_0.5.0_darwin_arm64.tar.gz"
      sha256 "a9612641b5f7860dea4ddee5d9f060203a24df31732fa387ecde6450e4e254b9"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.0/agentpad_0.5.0_darwin_amd64.tar.gz"
      sha256 "6418a81a3f4e6dd5107a8c4b81f3a00ff857b7eb58843030ecde2e06427620de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.0/agentpad_0.5.0_linux_arm64.tar.gz"
      sha256 "13bbe62d6db3bcd22dd4f7fb334d224f3d6ad3f87d1f666152bbc3994c9f1588"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.5.0/agentpad_0.5.0_linux_amd64.tar.gz"
      sha256 "0a37415d83bda642fc3bd75b065f44bcdc6469a18b974b188df892bc5d8fbdb4"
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
    assert_match "agentpad v0.5.0", shell_output("#{bin}/agentpad --version")
  end
end
