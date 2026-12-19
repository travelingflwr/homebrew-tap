class RexSessions < Formula
  desc "Every Rex session and agent, on every host, one key away"
  homepage "https://github.com/travelingflwr/rex-sessions"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.2.0/rex-sessions_darwin_arm64.tar.gz"
      sha256 "8389bdd83dcf409f93b918aed8d3e54f8d5e3d4227661a05b0f40e39d108a8f0"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.2.0/rex-sessions_darwin_amd64.tar.gz"
      sha256 "d9f826eabddad22e2158ccc2db392c999d3c2a623208fc773235f07ec9f653f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.2.0/rex-sessions_linux_arm64.tar.gz"
      sha256 "d44b7657abff2e23d052df7eb17d1d3b826f8b67c6ae465d5be143db7883a454"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-sessions/releases/download/v0.2.0/rex-sessions_linux_amd64.tar.gz"
      sha256 "c318f9f53347f6c13a60df046e8f786c56157be53dba6c5677a7da1897952303"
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
    assert_match "rexs v0.2.0", shell_output("#{bin}/rexs --version")
  end
end
