class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.10/agentpad_0.6.10_darwin_arm64.tar.gz"
      sha256 "56c9b96419257aa3887d99a339af50fd4675f237aca0d55a684bdeea3d7d1137"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.10/agentpad_0.6.10_darwin_amd64.tar.gz"
      sha256 "6b374a677984380f1f0eb763b813c61dd43c20b99876c41d9e705921a8cc29d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.10/agentpad_0.6.10_linux_arm64.tar.gz"
      sha256 "20e38c960480d7a90f548bd12f7257e881b609e535f8780a4fe3a435d8b9768a"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.10/agentpad_0.6.10_linux_amd64.tar.gz"
      sha256 "a4c655a1bf83dcb7bb0db06013cf4021824489e1dd3d5d431e04aff05a962541"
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
    assert_match "agentpad v0.6.10", shell_output("#{bin}/agentpad --version")
  end
end
