class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.0/rextree_darwin_arm64.tar.gz"
      sha256 "7f47a95883f2ca571db6ca9d97784f8b8b39fab04b76df787af44c5acbae058a"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.0/rextree_darwin_amd64.tar.gz"
      sha256 "5bcdd11672cb59daf9fc7f67ddc46dfd80bdd69203deae755c5d5bd6f83c8cc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.0/rextree_linux_arm64.tar.gz"
      sha256 "8c01b4869aa61a589fdc2ce10d7809403ef749a249f0032af69b8ee8510a8b0a"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.0/rextree_linux_amd64.tar.gz"
      sha256 "24ab0042caeefc475300847d789a22ddaaa54955804a23bbc80385383faf851f"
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
    assert_match "rextree v0.7.0", shell_output("#{bin}/rextree --version")
  end
end
