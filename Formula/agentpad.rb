class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.9/agentpad_0.6.9_darwin_arm64.tar.gz"
      sha256 "fb06b6dee7a01f822a7b70fa2cc999567797acc05b378b5e8f8d599bdafc7416"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.9/agentpad_0.6.9_darwin_amd64.tar.gz"
      sha256 "2e698b03111d2ce1e0049aeb76ff969c02a8e3e275082acdcfbdfdbff63e8213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.9/agentpad_0.6.9_linux_arm64.tar.gz"
      sha256 "4b0fecac9210e34065d184263dfdcf3e2390cb5ff34041899ef71506f341a247"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.9/agentpad_0.6.9_linux_amd64.tar.gz"
      sha256 "584739e16d601626de67a1d14559e3bdac904a44696fca76614e7607cd6c3cab"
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
    assert_match "agentpad v0.6.9", shell_output("#{bin}/agentpad --version")
  end
end
