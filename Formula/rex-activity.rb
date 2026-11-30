class RexActivity < Formula
  desc "Every coding agent running in Rex, at a glance, in a terminal pane"
  homepage "https://github.com/travelingflwr/rex-activity"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/travelingflwr/rex-activity/releases/download/v0.1.0/rex-activity_0.1.0_darwin_arm64.tar.gz"
      sha256 "6c2bb1e2e81d5f495694c411622e37a4d00d97c3e06ac0a615304c60ba609cc4"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-activity/releases/download/v0.1.0/rex-activity_0.1.0_darwin_amd64.tar.gz"
      sha256 "63e487bc0d1e0830f3b197fae039d3492763f864c76527ae05a01c2d0f75807c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/travelingflwr/rex-activity/releases/download/v0.1.0/rex-activity_0.1.0_linux_arm64.tar.gz"
      sha256 "69992a248daab16de5e2efd827381ae1de02938cfd73c0bbca2c3542905c5c6a"
    end
    on_intel do
      url "https://github.com/travelingflwr/rex-activity/releases/download/v0.1.0/rex-activity_0.1.0_linux_amd64.tar.gz"
      sha256 "d367bd01369ee3980b80bf84e653d9e6329942677f048fd1cc4be8688e7fb893"
    end
  end

  def install
    bin.install "rex-activity"
  end

  def caveats
    <<~EOS
      Add Activity to the Rex command palette:
        rex-activity rex-install
      For plan usage, put  in front of your
      Claude Code status line command (see the README).
      ★ Like it? A star helps others find it: https://github.com/travelingflwr/rex-activity
    EOS
  end

  test do
    assert_match "rex-activity v0.1.0", shell_output("#{bin}/rex-activity --version")
  end
end
