class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.2/agentpad_0.6.2_darwin_arm64.tar.gz"
      sha256 "8ff41aa926709eb71402ad7984c856c32a308f28958a5d8f2249452943e703d9"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.2/agentpad_0.6.2_darwin_amd64.tar.gz"
      sha256 "492fb1f44215c45bfdc9ab11d1109aec719e0452078004ad77ac1ab32b717aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.2/agentpad_0.6.2_linux_arm64.tar.gz"
      sha256 "1355d68b84e1024a455ba40026374588aa488498a419be7ff5d549700f754a2a"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.2/agentpad_0.6.2_linux_amd64.tar.gz"
      sha256 "37f0379832f32e69ced375272fe00450afe5ec42e3d0dcee5ed0c661274e040a"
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
    assert_match "agentpad v0.6.2", shell_output("#{bin}/agentpad --version")
  end
end
