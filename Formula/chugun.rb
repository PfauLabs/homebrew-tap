class Chugun < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/chugun"
  url "https://github.com/PfauLabs/chugun/releases/download/v0.2.0/chugun-0.2.0-aarch64-apple-darwin.tar.gz"
  version "0.2.0"
  sha256 "afa06dc284cc72f8e968805726b58c84ef4d05682e627dab1d9abb7dfdd22cbd"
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
