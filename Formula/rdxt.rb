class Rdxt < Formula
  desc "Markdown, made for Rex: read and write Markdown as real text in your terminal"
  homepage "https://github.com/travelingflwr/rex-doc"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.4/rdxt_0.4.4_darwin_arm64.tar.gz"
      sha256 "b7891f590b09dbcdc98ec908ae876fe62d7f1464de8368eecae03fefd9da4a99"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.4/rdxt_0.4.4_darwin_amd64.tar.gz"
      sha256 "9972cc1b86db578a15beade02c8577a25351a12a9763806d0a7ad06e04ab4ac7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.4/rdxt_0.4.4_linux_arm64.tar.gz"
      sha256 "928fbef7665f80d8e824cb1486f972bd2990796ea423fae8f103c8f88f622200"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.4.4/rdxt_0.4.4_linux_amd64.tar.gz"
      sha256 "a52b30f105d7dd0d3837a53dbe6db7f6b357d42734fb76143e774302c4afdd82"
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
    assert_match "rdxt v0.4.4", shell_output("#{bin}/rdxt --version")
  end
end
