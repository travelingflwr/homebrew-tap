class Rextree < Formula
  desc "Live file tree for Claude Code in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.2.0/rextree_darwin_arm64.tar.gz"
      sha256 "a012e3daeda8688dfa82fd3e70355fc139dbd7d10086a0b6dc5c783d76eaee7c"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.2.0/rextree_darwin_amd64.tar.gz"
      sha256 "b637f1b501c82688543b4b5ff99a3adc6928912f2d891a8bb788189bce5bae2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.2.0/rextree_linux_arm64.tar.gz"
      sha256 "4679f18cf399d8b794ff6b0483730984fdde9737d8246efaab33f464b9fdd58e"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.2.0/rextree_linux_amd64.tar.gz"
      sha256 "175b2e48e08f4f3129dbf30615b053176f8805893593da901d80d1214eb2db30"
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
    assert_match "rextree v0.2.0", shell_output("#{bin}/rextree --version")
  end
end
