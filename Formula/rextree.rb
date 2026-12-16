class Rextree < Formula
  desc "Live file tree for Claude Code in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.4.0/rextree_darwin_arm64.tar.gz"
      sha256 "dcb0396f16cdf915bf624d156be9404ce41997ac7e80dfae2592f9816122a2b3"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.4.0/rextree_darwin_amd64.tar.gz"
      sha256 "1fb38657f466b0684f1f8ddedd2428260533a23134c42cbe8752d8ef63991740"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.4.0/rextree_linux_arm64.tar.gz"
      sha256 "ff9c425475a29ab89092a642a2ce1b2812d6f8a0ffadce6ae4c02a03d155e02f"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.4.0/rextree_linux_amd64.tar.gz"
      sha256 "246f70153d5092dc428760733a2b8cc125d50fd6f52e688c1dbd2ed3f0c6f453"
    end
  end

  def install
    bin.install "rextree"
    pkgshare.install "rextree.lua"
  end

  def caveats
    <<~EOS
      In a Claude Code session in Rex, type:  ! rextree open
      To open it with every session, add the plugin:
        claude plugin marketplace add travelingflwr/rex-tree
        claude plugin install rextree@rex-tree
      To add "Open File Tree" to the Rex command palette, copy
      #{opt_pkgshare}/rextree.lua into ~/.config/rex/ and add to init.lua:
        pcall(function() require("rextree").setup{} end)
    EOS
  end

  test do
    assert_match "rextree v0.4.0", shell_output("#{bin}/rextree --version")
  end
end
