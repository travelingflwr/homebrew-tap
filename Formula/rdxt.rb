class Rdxt < Formula
  desc "Markdown, made for Rex: read and write Markdown as real text in your terminal"
  homepage "https://github.com/travelingflwr/rex-doc"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.0/rdxt_0.5.0_darwin_arm64.tar.gz"
      sha256 "69aea28a065ddcb632a9b4b1f9432a3457337e3495383c005d77217a8b21ee84"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.0/rdxt_0.5.0_darwin_amd64.tar.gz"
      sha256 "52556badc9006c5c4eaea41140fe4d5475c2735605c1759bd9fb7e5e61377a17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.0/rdxt_0.5.0_linux_arm64.tar.gz"
      sha256 "a6f98d5628d82fbeeed9e1aec50608b13e9823c853b1f5511d7bd5f9f6201723"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-doc/releases/download/v0.5.0/rdxt_0.5.0_linux_amd64.tar.gz"
      sha256 "a262e63a28ae50754a71c4291a4177c5683f8c89c745053a6376e0d66ad6945d"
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
    assert_match "rdxt v0.5.0", shell_output("#{bin}/rdxt --version")
  end
end
