class Rdxt < Formula
  desc "Markdown, made for Rex: read and write Markdown as real text in your terminal"
  homepage "https://github.com/travelingflwr/rex-doc"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.6.0/rdxt_0.6.0_darwin_arm64.tar.gz"
      sha256 "b47f865c51128a252698ab77544da4c1967c539d81fcf0b2be52d605fb4f33e7"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.6.0/rdxt_0.6.0_darwin_amd64.tar.gz"
      sha256 "17fcb55ab5d454599abdd1df7a6fef3945abee70db07e5ca075693d6d0f11482"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.6.0/rdxt_0.6.0_linux_arm64.tar.gz"
      sha256 "49369ed2a7ad4b595bc31abaea3ebad517744dd7a657f19e7642f16626989ebd"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.6.0/rdxt_0.6.0_linux_amd64.tar.gz"
      sha256 "ff68dc8dfa544b72e98c9bec51f9feb808c4432f7cd3dce0b37bd46176a659fa"
    end
  end

  def install
    bin.install "rdxt"
    bin.install_symlink "rdxt" => "rex-doc"
  end

  def caveats
    <<~EOS
      Make rdxt feel built into Rex (Cmd-click, the palette, agent skills):
        rdxt setup
      ★ Like it? A star helps others find it: https://github.com/travelingflwr/rex-doc
    EOS
  end

  test do
    assert_match "rdxt v0.6.0", shell_output("#{bin}/rdxt --version")
  end
end
