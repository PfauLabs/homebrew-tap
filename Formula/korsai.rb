class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.14.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.1/korsai-0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "cdbbb0200f6d6c789ef6f9572872512196e72b8bc93a741e13c099a494f02882"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.1/korsai-0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "0f5fb6ee5bffecb0ee1ef9b7555a682ffdb336eb3d18ef00e2475aec8b990511"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.1/korsai-0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d76aa468d34cf7b63520d3a7e7d005403043648d5e2d76984140e11fa57bd064"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.1/korsai-0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c35282ca00a41d5b8a84e89bf5319515666dc336912f875486dcf701bd087cb"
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
