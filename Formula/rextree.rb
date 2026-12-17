class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.0/rextree_darwin_arm64.tar.gz"
      sha256 "8f450cd85e8ed5d3c8821449c71d007b7255047fb89425dd3156807116bbc9cd"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.0/rextree_darwin_amd64.tar.gz"
      sha256 "454d7773b968ba7b1a26e798ce5fc3587f05ca04b2c2d5023a63cba542cea17d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.0/rextree_linux_arm64.tar.gz"
      sha256 "1a3d582b2347d6757fe78718ae7ad559b13741cce5de75e306de5976cbcab0ee"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.0/rextree_linux_amd64.tar.gz"
      sha256 "00b1bc2283345cbd1fb2ea927df0dc40cadfa7680794121528b4d2f27aed8a6b"
    end
  end

  def install
    bin.install "rextree"
    pkgshare.install "rextree.lua"
  end

  def caveats
    <<~EOS
      In a Claude Code or Codex session in Rex, type:  ! rextree open
      To open it with every session, add the plugin:
        claude plugin marketplace add travelingflwr/rex-tree
        claude plugin install rextree@rex-tree
      For Codex, add its SessionStart hook, then trust it in /hooks in Codex:
        rextree setup codex
      To add "Open File Tree" to the Rex command palette, copy
      #{opt_pkgshare}/rextree.lua into ~/.config/rex/ and add to init.lua:
        pcall(function() require("rextree").setup{} end)
    EOS
  end

  test do
    assert_match "rextree v0.6.0", shell_output("#{bin}/rextree --version")
  end
end
