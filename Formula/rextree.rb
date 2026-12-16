class Rextree < Formula
  desc "Live file tree for Claude Code in a Rex pane"
  homepage "https://github.com/travelingflwr/rex-tree"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.3.0/rextree_darwin_arm64.tar.gz"
      sha256 "7cf59fc2a989965d21ec17a0b367532084a7d7f9482d19e55b7e56d0e68a93cc"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.3.0/rextree_darwin_amd64.tar.gz"
      sha256 "331671b8ee50ffee5f3dfb6deee17b01f0028ffcae547b2686b090a4468948de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.3.0/rextree_linux_arm64.tar.gz"
      sha256 "7d82ff7b29c31bb1891c861292d3c5c91f66894387b968fddc8fb84094b7bfc4"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-tree/releases/download/v0.3.0/rextree_linux_amd64.tar.gz"
      sha256 "d3329a08f0cd60e6ad9f02f8e583cd1b29b8f89a51caa9eb2cb7ded92adbd88e"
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
    assert_match "rextree v0.3.0", shell_output("#{bin}/rextree --version")
  end
end
