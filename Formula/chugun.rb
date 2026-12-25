class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.1/chugun-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "94bc5fa7edeb0e1f3f4ab78d94dbfab147791fe4546e59fff89508c258bedd0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.1/chugun-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f4f0b0097174e59456f763bed260ad3049fed6c1905540a5a498a62766d6edd"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.1/chugun-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "329f77661e4e153f0a884f856c14a7f22ed5436dff218c325e7622ca4202bae8"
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
