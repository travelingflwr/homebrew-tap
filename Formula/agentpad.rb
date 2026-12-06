class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.8/agentpad_0.6.8_darwin_arm64.tar.gz"
      sha256 "ae2695e7cbcad18647929181c117a91a9961ed83694a531c9fa68f13acaaa543"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.8/agentpad_0.6.8_darwin_amd64.tar.gz"
      sha256 "25a18298d4dc7d41fe1fbd766fa52c5c3064815467b96ac26ac81b9b24191735"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.8/agentpad_0.6.8_linux_arm64.tar.gz"
      sha256 "e624bb92fcd779521d533bf74b0d84d518db40fd98720ddd5b2d4029df999cf1"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.8/agentpad_0.6.8_linux_amd64.tar.gz"
      sha256 "252f58e7f1e8d04373ce6a853b7a3b596abea212187347f417f41e031b58480b"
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
    assert_match "agentpad v0.6.8", shell_output("#{bin}/agentpad --version")
  end
end
