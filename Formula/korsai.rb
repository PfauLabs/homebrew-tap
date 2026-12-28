class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.23.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.0/korsai-0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "f5f517193884b84d166242d0c792789bf43d57ec69a76b7d71270ceca2c059e8"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.0/korsai-0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2fc8844b5f9be625432ac1de9b158df4b210625702edb1d6ba41c53e29af4b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.0/korsai-0.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bdbb9b4663b792ce39ddbca75bad256f3ae52d3c18cdb03e63b9aad09679ca42"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.0/korsai-0.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6423f780fbeb094527c2de757db4322d332571dc45cd58c6eba55ed045c6a0ee"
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
