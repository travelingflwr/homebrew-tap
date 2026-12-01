class Agentpad < Formula
  desc "Claude Code, at home in Rex: approval sheets and an agent board drawn with kitty graphics"
  homepage "https://github.com/travelingflwr/agentpad"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.1/agentpad_0.3.1_darwin_arm64.tar.gz"
      sha256 "9fb8110166f4ab16c0d36f7608e6831a5e3d0b07917b99fedd85677a95b8ce52"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.1/agentpad_0.3.1_darwin_amd64.tar.gz"
      sha256 "38eb8a413d5d467711863233528ca1d5c11cd0c20026a447c805a762a93e977c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.1/agentpad_0.3.1_linux_arm64.tar.gz"
      sha256 "5154b961b6e75837e57b7c7cd32db96895573ed9fac666d12414c15763ab779d"
    end
    on_intel do
      url "https://github.com/travelingflwr/agentpad/releases/download/v0.3.1/agentpad_0.3.1_linux_amd64.tar.gz"
      sha256 "a8029a6cfadb7135744bfdc4fbb7a49ebeb062578fbac08a6383666f5da4fbbd"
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
    assert_match "agentpad v0.3.1", shell_output("#{bin}/agentpad --version")
  end
end
