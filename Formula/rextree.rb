class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.3/rextree_darwin_arm64.tar.gz"
      sha256 "37f68618503a4f3a0b7e1f39807631f26ef53fc690fef3eeca33faa94901f421"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.3/rextree_darwin_amd64.tar.gz"
      sha256 "da4a830f8920faec9d8c6569c11d0c9a4b81c3147ee52639df3645a796127fbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.3/rextree_linux_arm64.tar.gz"
      sha256 "3cdfac0e7fc60e68e78e91a80fa9c023f39b939b9ef5b0de6349dce917a18860"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.3/rextree_linux_amd64.tar.gz"
      sha256 "763c39a4b6c83583d1681483fc4c0ae037dbb760bc119b294e81754457c484c4"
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
    assert_match "rextree v0.7.3", shell_output("#{bin}/rextree --version")
  end
end
