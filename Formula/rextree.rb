class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.2/rextree_darwin_arm64.tar.gz"
      sha256 "0ccb8ccc7771646b3aa67b904e0b988588cdf75842e5e3205941dfc46251d812"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.2/rextree_darwin_amd64.tar.gz"
      sha256 "2af747ceb63e7529c7daa37d6136a1834b66d810bd9c3949c2c3f01fff7a6cc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.2/rextree_linux_arm64.tar.gz"
      sha256 "453ef653ec194240d259998b4415c6fa6d590e3278f5d3bb4755afd228cb08e7"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.2/rextree_linux_amd64.tar.gz"
      sha256 "94557d3ef47a7c0b5f7ed2a0b8994b14f3388f84bccba6d6722806d3b7026578"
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
    assert_match "rextree v0.7.2", shell_output("#{bin}/rextree --version")
  end
end
