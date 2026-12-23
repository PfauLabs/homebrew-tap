class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.17.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.17.0/korsai-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "631d7e70e87127a417a07278db90562fdc74767aed561391db8085da1e7797a5"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.17.0/korsai-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "cc08a1590e9c864019d02ab305daa3a621c9ed60d7296b4daf1c3a023d931794"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.17.0/korsai-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d4df9c345377f2cdc17d93d9e223191170157a412e031de5bfe76cde6981375"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.17.0/korsai-0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8025da4ac748157d31a8617eafba2b1de7d5c16809c58a858630516e1bc1d8ff"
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
