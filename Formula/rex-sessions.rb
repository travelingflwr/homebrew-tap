class RexSessions < Formula
  desc "Every Rex session and agent, on every host, one key away"
  homepage "https://github.com/travelingflwr/rex-sessions"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.1.0/rex-sessions_darwin_arm64.tar.gz"
      sha256 "c6a48014c3fb96e9f6529e0d47fba641e3ffb5aa0d31a90100c884a5f80757fe"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.1.0/rex-sessions_darwin_amd64.tar.gz"
      sha256 "06509485e2d0f5924c4ca8604dc630fda66ef59ab85dce973ada971a0a1990aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.1.0/rex-sessions_linux_arm64.tar.gz"
      sha256 "b5975fa1dd986757769a9a0e3f6fbec3500d53b8371092c00feffc91bd046b35"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.1.0/rex-sessions_linux_amd64.tar.gz"
      sha256 "23dc4cd649a9cb94aa50eef665e2d5add3bf5ee8a763103058358037f544929a"
    end
  end

  def install
    bin.install "rexs"
    bin.install "rexs-ui" if File.exist?("rexs-ui")
    pkgshare.install "rexs.lua"
  end

  def caveats
    <<~EOS
      To add "Switch Session…" to Rex, with Ctrl-A Z:
        cp #{opt_pkgshare}/rexs.lua ~/.config/rex/
      then add to ~/.config/rex/init.lua:
        pcall(function() require("rexs").setup{ key = "ctrl+a>z" } end)
      and run: rex config reload
    EOS
  end

  test do
    assert_match "rexs v0.1.0", shell_output("#{bin}/rexs --version")
  end
end
