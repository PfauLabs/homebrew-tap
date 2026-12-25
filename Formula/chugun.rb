class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.3.0/chugun-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "4369d8886b12a8799f4c0d5df16ffc283b36259c3522fb0fa4c4ebd82790d724"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.3.0/chugun-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ec33fd9fa0d083e917be2af4286403bf4963ec084fbb8eb99cfa011f9978209"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.3.0/chugun-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e6f98560f6cd77041e17d7a5ecb308d3a49b1699914d3d53946d8fd62ae043a"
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
