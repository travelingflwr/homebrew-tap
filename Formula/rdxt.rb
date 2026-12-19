class Rdxt < Formula
  desc "Markdown, made for Rex: read and write Markdown as real text in your terminal"
  homepage "https://github.com/travelingflwr/rex-doc"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.1/rdxt_0.5.1_darwin_arm64.tar.gz"
      sha256 "4a1a37e558b48bc1c6496d99c3e039c2a81410f1b80607461b6226001d385771"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.1/rdxt_0.5.1_darwin_amd64.tar.gz"
      sha256 "1594c5ac5350dc285f04d3f954df21817f3c3042336413c268bb5e5b73a2966d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.1/rdxt_0.5.1_linux_arm64.tar.gz"
      sha256 "c1b04e7d16f686461c5bf37532dfaa493c4452a8c7d2634dff3bd62e8ebf44b5"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.1/rdxt_0.5.1_linux_amd64.tar.gz"
      sha256 "a30141918a8a77eefc64a943b935d857147c5292dcdfa7a8a80795fbcd06de94"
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
    assert_match "rdxt v0.5.1", shell_output("#{bin}/rdxt --version")
  end
end
