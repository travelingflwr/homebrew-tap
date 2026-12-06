class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.7/agentpad_0.6.7_darwin_arm64.tar.gz"
      sha256 "d07c4909d6b9082b47fb84ab0b792993a33432dc05f8dfda011146f644aad4df"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.7/agentpad_0.6.7_darwin_amd64.tar.gz"
      sha256 "c97e05af8da6c6b27b901b637a62982333631f9947b4f29bf2538bbd2c4c88e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.7/agentpad_0.6.7_linux_arm64.tar.gz"
      sha256 "3908c445cffc346a0f84838cc7b0be21abd8d2573da58f78383ebf5c1f23feea"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.7/agentpad_0.6.7_linux_amd64.tar.gz"
      sha256 "42c9518628f489615517890c0fd0257e5d035c17f14a7bc4f851e6232f697a30"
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
    assert_match "agentpad v0.6.7", shell_output("#{bin}/agentpad --version")
  end
end
