class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.18.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.18.1/korsai-0.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "7dc17f0747c5f1ab1065928167ce9934ffa697995a5aeecbe6e5e34256368f45"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.18.1/korsai-0.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "f5c8337906b836ee2905102b88769cb07dc76d0f4b6e6c5800029ae9c3640280"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.18.1/korsai-0.18.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1d115d558116476fe606b902c0b71e37bec542662f6ccd3d1419d9d8a378453"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.18.1/korsai-0.18.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59256e5ecdf0a5949a5de1513f8fd855b0609db86589eda4f6f4a2bd0759acca"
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
