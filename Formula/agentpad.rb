class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.0/agentpad_0.6.0_darwin_arm64.tar.gz"
      sha256 "c994f26b128153e3b71b4e46d088a602fc8d1c570ea1df5705cc3c33ff0a8877"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.0/agentpad_0.6.0_darwin_amd64.tar.gz"
      sha256 "e1602ea5ea2ce71a527d73eea6630889a29ad2c916710d58a614f51e6603f334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.0/agentpad_0.6.0_linux_arm64.tar.gz"
      sha256 "df9bb965d75df8d5aab9fe252279825dfb754039578463feeb3f7ad2b25550a5"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.6.0/agentpad_0.6.0_linux_amd64.tar.gz"
      sha256 "5b736c740e17562159e0ab0b4c1fbfa2fded8b015a954fb092a030d4241cd819"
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
    assert_match "agentpad v0.6.0", shell_output("#{bin}/agentpad --version")
  end
end
