class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.2/rextree_darwin_arm64.tar.gz"
      sha256 "8e624f86da2638bcd19fa91de4e209ec046d07380dcef6bfab18d9e3313568c5"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.2/rextree_darwin_amd64.tar.gz"
      sha256 "0c3d7fce623ffc37de7f349da67e2d6ac0c2bb8f9adb19336cdb5ca4f807a06d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.2/rextree_linux_arm64.tar.gz"
      sha256 "031d8618b49d762ff82056b8c085529565365b4a4a2142bf6576ddf404a6c2c5"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.2/rextree_linux_amd64.tar.gz"
      sha256 "b614b2b008325593a3a01e0911e522f2889e5f0b6c8f7d015579aa4d55e43a80"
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
    assert_match "rextree v0.6.2", shell_output("#{bin}/rextree --version")
  end
end
