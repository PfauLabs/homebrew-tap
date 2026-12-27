class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.5/chugun-0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "8ff0ad3e03c121e7a72d9da5fed331ff0d1ebfbf58f722ab9d85fabbac8b9d6a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.5/chugun-0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbb6a82f1357a048eb09172645eb8f29dbb37f80e1790969815694d96bd805e6"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.5/chugun-0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "876502e18bea96f88e640bd33ca97d2789bf5cfa66caac5fbb0cf379576bff11"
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
