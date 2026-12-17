class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.3/rextree_darwin_arm64.tar.gz"
      sha256 "3f076fdd497b7e9ac93c4e3e1b8f184c8541029b41024ec6af3c04d4ecab52c6"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.3/rextree_darwin_amd64.tar.gz"
      sha256 "00e454d5301b68b43f03d3abbef9bf6316482704da4d424a85287386b1294862"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.3/rextree_linux_arm64.tar.gz"
      sha256 "1fb91ae96609decbe614fcfb48870eb4c744565ff9f3009040b16c36be0f5837"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.3/rextree_linux_amd64.tar.gz"
      sha256 "c62a60c6fdacccec0368140b076430e30521bd5218f72db2a02dfbc1f78bbe2a"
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
    assert_match "rextree v0.6.3", shell_output("#{bin}/rextree --version")
  end
end
