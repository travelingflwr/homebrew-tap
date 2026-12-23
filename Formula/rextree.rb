class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.1/rextree_darwin_arm64.tar.gz"
      sha256 "f4304d600126551ba7a53f8be7f9ce8b318de955510db5b2fbf866282c3ba20e"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.1/rextree_darwin_amd64.tar.gz"
      sha256 "24954849aed220df20439ac89f1db5472d43f73775eacaeab1758d69f751ecc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.1/rextree_linux_arm64.tar.gz"
      sha256 "5481a8c2f223e000c79e6cdd824d665547794d9a3b446f8cae1b50ae1b57b118"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.7.1/rextree_linux_amd64.tar.gz"
      sha256 "b18d65e613195ab3f17b5e68083479ab97949dd50ad91be94d1c70c6b07dfe73"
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
    assert_match "rextree v0.7.1", shell_output("#{bin}/rextree --version")
  end
end
