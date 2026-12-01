class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.2.0/agentpad_0.2.0_darwin_arm64.tar.gz"
      sha256 "d19238032552c8045af2ae57e32f2cfd77337110d9665a0256572e0b79abde4c"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.2.0/agentpad_0.2.0_darwin_amd64.tar.gz"
      sha256 "3cdcc54bd13b95f042f148f064416d67b8e7a413049395325ec5841fe69f210f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.2.0/agentpad_0.2.0_linux_arm64.tar.gz"
      sha256 "788661d2b18bd82fa00697b5a5eb7c0d4306e27b7a1de5edd5b60ff473f238c2"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.2.0/agentpad_0.2.0_linux_amd64.tar.gz"
      sha256 "755de1981f536e54564c7fd152e8e58c2474f3ff9eb6dbbe5d0757d2d304d330"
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
    assert_match "agentpad v0.2.0", shell_output("#{bin}/agentpad --version")
  end
end
