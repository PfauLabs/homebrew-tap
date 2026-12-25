class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.2/chugun-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "b8462b7f4930a04e1fdc0df5d256d34e9ee995158386f08d8f4ba3ee79eaac35"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.2/chugun-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efde071e008fda8ffc02ab60041034944bd5ec1c19b7d708e48d0387c525f694"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.2/chugun-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6457814e1b82d43f630eae8c3aa344a084d42704c9cf15e561fe11aaa4e8d4e3"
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
