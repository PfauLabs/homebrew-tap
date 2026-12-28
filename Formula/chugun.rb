class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.7/chugun-0.4.7-aarch64-apple-darwin.tar.gz"
      sha256 "2b8fe3815da8f6b03d4cd125dce105d0d58a999a5441f46d6ad767d4f3f860a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.7/chugun-0.4.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77da6d6fe9c7ca6ba99c1577ee5ab11d311ded9b57956118324ead7f66d52af7"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.7/chugun-0.4.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "400f8a4b9cf0f7de219775b6761f074c3a7989b7938d8257639cebe86950f1de"
    end
  end

  def install
    bin.install "chugun"
  end

  def caveats
    <<~TEXT
      Make Cargo use chugun:
        chugun init
      Before you uninstall chugun, take it out of the Cargo configuration, or Cargo stops working:
        chugun init --remove
    TEXT
  end

  test do
    assert_match "chugun #{version}", shell_output("#{bin}/chugun --version")
  end
end
