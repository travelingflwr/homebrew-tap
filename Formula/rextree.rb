class Rextree < Formula
  desc "Live file tree for Claude Code and Codex in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.4/rextree_darwin_arm64.tar.gz"
      sha256 "fae7b3441398606841ec4e0569afc9df54c77f94a37c0d253901c82c0786b486"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.4/rextree_darwin_amd64.tar.gz"
      sha256 "f333bb6d6ccfd9241233792cd0dc6df45597f34a1a9da3cfe2d48a4373820b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.4/rextree_linux_arm64.tar.gz"
      sha256 "2464027abc26b8743c038cfac5622c1ded4301bf22ed65e3f975588cc130cf0d"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.6.4/rextree_linux_amd64.tar.gz"
      sha256 "a65f46af2121bca7ca5c06405de4c7ce893c3d2336d28f1d108042b4a8ac5a39"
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
    assert_match "rextree v0.6.4", shell_output("#{bin}/rextree --version")
  end
end
