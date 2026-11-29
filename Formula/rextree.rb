class Rextree < Formula
  desc "Live file tree for Claude Code in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.1.0/rextree_darwin_arm64.tar.gz"
      sha256 "92f57c9193c215770afc5103ac4790bcda7f4e1cf0d8af9767a485af973c2bf9"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.1.0/rextree_darwin_amd64.tar.gz"
      sha256 "a44039fe549444be95944f69985023b3f6e774daee7db523d74d74798e665685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.1.0/rextree_linux_arm64.tar.gz"
      sha256 "46648a61b37fdc2ee8f4970e66122b38a3442404c8d4923ca9c0dddc359c3dc9"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.1.0/rextree_linux_amd64.tar.gz"
      sha256 "ff389b59cc12f7f6006c27ec0aeea49c62b871bfe6f0874d46d0f2039eabb283"
    end
  end

  def install
    bin.install "rextree"
  end

  def caveats
    <<~EOS
      In a Claude Code session in Rex, type:  ! rextree open
      To open it with every session, add the plugin:
        claude plugin marketplace add travelingflwr/rex-tree
        claude plugin install rextree@rex-tree
    EOS
  end

  test do
    assert_match "rextree v0.1.0", shell_output("#{bin}/rextree --version")
  end
end
