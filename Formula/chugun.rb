class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.8/chugun-0.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "b56f270318ab2ce4fc135309e96e98a51a0146b835ea090977f8ee2a29bd6fff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.8/chugun-0.4.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b43bebf670be9aedc1aed9d921b15ee90d6b682290dec878e0b0e64453f9af17"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.8/chugun-0.4.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d088b98800e5216fdaf231c7aa7b2a5cabbc93728015473ca97278fa8aa9a4f"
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
