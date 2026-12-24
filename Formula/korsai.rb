class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.21.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.0/korsai-0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "4426058e58bda9c5b47f5366d7f45ca77bceeabea8fae53f0c96ec3f81ef60bb"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.0/korsai-0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ac8d216dd6e1d4fa74635c5450ddc8a99691c0e42cde02feed4d9213f137f7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.0/korsai-0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc4f7456a40dd47a10c1b1ea5ca9e69ce9dfe5079b798730f905ee280b381ece"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.0/korsai-0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0a482572204c6c493a0ae75894c9289730b70a9306ed73b6cd5e7e575e857e9"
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
