class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.7.0/agentpad_0.7.0_darwin_arm64.tar.gz"
      sha256 "8d8de51361276f8c617b388307b9384d7061f062582c7ad2128d806cd6acc331"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.7.0/agentpad_0.7.0_darwin_amd64.tar.gz"
      sha256 "164846643fd95ceebc7000fd29bfba88de695c00085c45a9e5ecfe603d172797"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.7.0/agentpad_0.7.0_linux_arm64.tar.gz"
      sha256 "133e5eb9edb6ce82ca1f1fb96932ff5d308f1c3136c34da1df02d54268faaaa5"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.7.0/agentpad_0.7.0_linux_amd64.tar.gz"
      sha256 "2fb851054d513e6996afad91fbb61e4af0c5a7461217800ff5f60e247e7d798d"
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
    assert_match "agentpad v0.7.0", shell_output("#{bin}/agentpad --version")
  end
end
