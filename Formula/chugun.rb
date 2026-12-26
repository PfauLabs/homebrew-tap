class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  version "0.4.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.3/chugun-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "b1748c5d0d2f5c85fb26821e94359b898c4815d8bd03fda0b014baadbdfaa29e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.3/chugun-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f85d7439d86386ba7809770444e025a1467b52468a3a8afbaa6952774ab82d40"
    end
    on_arm do
      url "https://github.com/PfauLabs/chugun/releases/download/v0.4.3/chugun-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9455e88a71cda90632e0f89796673b9628e5656789427f4cbad77f3e31832b06"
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
