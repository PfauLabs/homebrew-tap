class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.12.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.0/korsai-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "778e4a0b711994cf8b3ed793264636c239a1329f300c60aaf8e668b64e1e48e6"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.0/korsai-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c9f7c8996ff784e791afb1c2c84c58d3d111b6930556693d26d51e574925595"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.0/korsai-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1dfe96812f07c1c4a8fe5d66af926d6323777dcef4bb8e9f97848c3167548586"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.0/korsai-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e8e91c37f105588413f93974d015b5ed699b919bf40840f288ea0da6067348b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/korsai"
    bin.install_symlink libexec/"bin/korsai" => "cargo-korsai"
  end

  test do
    assert_match "korsai #{version}", shell_output("#{bin}/korsai --version")
    assert_match "korsai #{version}", shell_output("#{bin}/cargo-korsai korsai --version")
  end
end
