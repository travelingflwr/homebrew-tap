class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.1/rextree_darwin_arm64.tar.gz"
      sha256 "db5364355563a677329c8ec81127bd4186953ae4a2c8d686a2eb5d209c46f1e0"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.1/rextree_darwin_amd64.tar.gz"
      sha256 "1b03a25ec7c78c758f3848d645fc28f0b0e572d65bbf311815656f87a73ccbba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.1/rextree_linux_arm64.tar.gz"
      sha256 "e1aafe9af40c318274463f33ae9f636683a93a8742295dc2922518bb7f5a25cc"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.1/rextree_linux_amd64.tar.gz"
      sha256 "cf8446e07b1342d18f2f10da92ee5c9dcb700df1ef542b02f69f8a8b68ad0901"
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
    assert_match "rextree v0.6.1", shell_output("#{bin}/rextree --version")
  end
end
