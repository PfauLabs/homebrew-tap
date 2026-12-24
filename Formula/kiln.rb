class Kiln < Formula
  desc "One Rust build for all your git worktrees"
  homepage "https://github.com/PfauLabs/kiln"
  url "https://github.com/PfauLabs/kiln/releases/download/v0.1.0/kiln-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "6378a97f3acaf5f3805e9ca8b65b27b5bca1211a3eaa758bf93aa29031536e17"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kiln"
  end

  def caveats
    <<~TEXT
      Make Cargo use kiln:
        kiln init
      Before you uninstall kiln, take it out of the Cargo configuration, or Cargo stops working:
        kiln init --remove
    TEXT
  end

  test do
    assert_match "kiln #{version}", shell_output("#{bin}/kiln --version")
  end
end
