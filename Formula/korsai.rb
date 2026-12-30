class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.25.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.0/korsai-0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "2691f62860e50ce405661ad0b90a3fbcf8cb4ea341efa3e9c8d8f439e605a67a"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.0/korsai-0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "193ca4732ec615660b2447d5ad36ff2af087019b0d5a09f83dfaacdda27bf1c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.0/korsai-0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc3cb42f8c71d52b60368ac352ebb8f8ee5b93a62ac1fbe65a901a6bea6f436b"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.0/korsai-0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6cb8b35901a5e165f30160c578f30b947fedc58e7fd9fea073c4b62d11a68b7"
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
