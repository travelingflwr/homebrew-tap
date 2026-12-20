class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.9.0/agentpad_0.9.0_darwin_arm64.tar.gz"
      sha256 "c50f6dcc7c998f114759de454f117c625c6bf18bc13c96985e58c79cdb4bb552"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.9.0/agentpad_0.9.0_darwin_amd64.tar.gz"
      sha256 "2d36d0faf86e24c6bb8b15ce47ac3cab0c50bbfb096954bc6937d61f22f12a34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.9.0/agentpad_0.9.0_linux_arm64.tar.gz"
      sha256 "49f3b1c08b914a6ad6efcd7b68b941ad472167cda7b07017e338d2d1d49adab2"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.9.0/agentpad_0.9.0_linux_amd64.tar.gz"
      sha256 "2e9faedfa5767ba13029cf378ee9bb96a76a51bc3951e08d612cbbea2e9673e7"
    end
  end

  def install
    bin.install "agentpad", "agentpad-engine"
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
    assert_match "agentpad v0.9.0", shell_output("#{bin}/agentpad --version")
  end
end
