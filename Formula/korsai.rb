class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.19.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.19.0/korsai-0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "f3cf895bcad6bb9d03eac03865dc746db36f6528aca6c136386d0cce06fd2aec"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.19.0/korsai-0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1c938788a5595d5fcae3c7f1695d4145f485d2c28d143cc1bf3ba9e0819b1ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.19.0/korsai-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfc1621bce962799b97ca9f9d278f55997b0140141fb85605133224698a10ddd"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.19.0/korsai-0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5e3397aba62ffe6f0d50482b859dede46117973ef0eb829967fe5cffc4a6439"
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
