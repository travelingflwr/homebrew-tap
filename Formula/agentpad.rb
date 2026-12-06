class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.6/agentpad_0.6.6_darwin_arm64.tar.gz"
      sha256 "9db17251bf4562b03d6a743f55b628145fc85876b3ceec60e5a655cb82da798d"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.6/agentpad_0.6.6_darwin_amd64.tar.gz"
      sha256 "79d81f9a4e862bdcefa7b0c8d74f6184358e65756a240876b2f3f72d2a5697e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.6/agentpad_0.6.6_linux_arm64.tar.gz"
      sha256 "41d1e5843ba5787043230592fb597f8c117c8441552e9e102805456223374d66"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.6/agentpad_0.6.6_linux_amd64.tar.gz"
      sha256 "bf9bc9b6a641f77f999650ad41cb50a53ee1366d45eb4998d4d3499088d50231"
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
    assert_match "agentpad v0.6.6", shell_output("#{bin}/agentpad --version")
  end
end
