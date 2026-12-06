class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.1/agentpad_0.6.1_darwin_arm64.tar.gz"
      sha256 "add0d221f0e7303a61934a377b2e2cd4f7cb1a75a97299941d44dcf6b7b0e460"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.1/agentpad_0.6.1_darwin_amd64.tar.gz"
      sha256 "0799b00ed16fce47a54cae1c7022bbbc1c51107e101703ca67ec90c127af7a35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.1/agentpad_0.6.1_linux_arm64.tar.gz"
      sha256 "f0e5c1b4e0cb7e044d3f8fe1a6e340152d8283c015c4837010f9bb5d11528ced"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.1/agentpad_0.6.1_linux_amd64.tar.gz"
      sha256 "a4b44b4d4f733ef9877502d88232e16d013c0503c7930454fa996511d076df78"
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
    assert_match "agentpad v0.6.1", shell_output("#{bin}/agentpad --version")
  end
end
