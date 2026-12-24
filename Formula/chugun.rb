class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  url "https://github.com/PfauLabs/chugun/releases/download/v0.2.1/chugun-0.2.1-aarch64-apple-darwin.tar.gz"
  version "0.2.1"
  sha256 "042612584a67f2b8c8554962f08fb400d9c41de83a5b6d9ece68893e8fb175ba"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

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
