class Rextree < Formula
  desc "Live file tree for Claude Code in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.5.0/rextree_darwin_arm64.tar.gz"
      sha256 "49043c6c40a4e5cfee4d016803ac8c33c988be5a560f8cbe290449b540a59ac4"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.5.0/rextree_darwin_amd64.tar.gz"
      sha256 "97331210af223cf538a617194a0f2d5b242409ff9abe2fc213664282ffbee9fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.5.0/rextree_linux_arm64.tar.gz"
      sha256 "0f1cacf01299b4fc326d2edcaae3dc29f0faa0112420d3ca8a7037dedc9099b9"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.5.0/rextree_linux_amd64.tar.gz"
      sha256 "8ce404a371a8aab49779d7fc0276ab4c43b9f7fa09ec5aaa72bbae7c2a07aab6"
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
    assert_match "rextree v0.5.0", shell_output("#{bin}/rextree --version")
  end
end
