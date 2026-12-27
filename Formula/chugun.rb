class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.4/chugun-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "4db2f4df6f27adf3ce1d7fe51e6fa55decc9a2731dad81a14f721911554a5055"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.4/chugun-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2777d06689d644c05e2d0ed18b225e2e781bef9b43e25aad75df12077422899"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.4/chugun-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eaa48c219856110468d57090277e5d8aa0668ab32c9ddac69b658a5d88d4b061"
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
