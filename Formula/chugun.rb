class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.6/chugun-0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "776223ddd8f33694795484763865b470a21434d29f57f39a1106221e8e4903a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.6/chugun-0.4.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ed99a999f099f19df8f7d538112e9f90a1c355e358add6b4e2c8c389442bc1a"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.6/chugun-0.4.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1037cdad6565ab173bd1c12e62e0d8966eb6ab67f33d0b97e99a1882675c58f"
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
