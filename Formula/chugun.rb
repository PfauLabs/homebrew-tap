class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.0/chugun-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "80748a0e36d0a215f3f621ccb9a530aabed898af121413608fec8fffaee057cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.0/chugun-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6224f139c7b859b4a884820ad00c5ab93d783b83c0a6540794b873c8165bc5d5"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.0/chugun-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ec6a3101360b015e5869238ef09c536e6e308cda9ac484735e8d55917b9195d"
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
