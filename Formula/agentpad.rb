class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.0/agentpad_0.3.0_darwin_arm64.tar.gz"
      sha256 "7e535f49e2b4fa098509115cee304488a96848eebe46434a2925a0c912997f1c"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.0/agentpad_0.3.0_darwin_amd64.tar.gz"
      sha256 "82cc2498dc0b802f5e49060f7cb2932b35cadf76de0413f683abe561f90417e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.0/agentpad_0.3.0_linux_arm64.tar.gz"
      sha256 "269b4503655c65d13629e6598ed28ff53464c0f66d63316c7d6caabf6613932f"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.0/agentpad_0.3.0_linux_amd64.tar.gz"
      sha256 "3321ef4204de11c728610999d95f465514549d93656420abfb9ca4fcd8a73ece"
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
    assert_match "agentpad v0.3.0", shell_output("#{bin}/agentpad --version")
  end
end
