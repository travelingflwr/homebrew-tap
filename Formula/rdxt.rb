class Rdxt < Formula
  desc "Markdown, made for Rex: read and write Markdown as real text in your terminal"
  homepage "https://github.com/travelingflwr/rex-doc"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.5/rdxt_0.4.5_darwin_arm64.tar.gz"
      sha256 "85fcd49c91a8f48f1b3e0a43161abeb5586207d2cfe29ee4c1ea6c7828b1a4dc"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.5/rdxt_0.4.5_darwin_amd64.tar.gz"
      sha256 "3aa4ab529f69a1c86528c7fc990540bf3d2bff5d312b2b5258ffb38076d1005b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.5/rdxt_0.4.5_linux_arm64.tar.gz"
      sha256 "f97c64f5bfc4136d6676ef50cefee957be3808a7774b6f2ad52a6f0d03ec02e8"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.5/rdxt_0.4.5_linux_amd64.tar.gz"
      sha256 "db9976e48d951c4dba34aff2e966b374a04aeddca18c95dc84ef556ad6682ef8"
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
    assert_match "rdxt v0.4.5", shell_output("#{bin}/rdxt --version")
  end
end
