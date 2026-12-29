class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.23.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.1/korsai-0.23.1-aarch64-apple-darwin.tar.gz"
      sha256 "0258276f2f5dcacd257dc3912e9b04805acd32d2273bc0e496566bb92ca6d540"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.1/korsai-0.23.1-x86_64-apple-darwin.tar.gz"
      sha256 "cded48feea59b7919e3f4e8cf862f323181044c1e1a5f57ecc9a92c9f5df3aba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.1/korsai-0.23.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fe37b94e02eaa59de27cd6900e69bfd934ca58f7bcda1e38e0e8ac9fbd74019"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.23.1/korsai-0.23.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "618624ab86e56d6b8cbd2f73ed802553841cfc309978f3d59bd7a7a0e7ccabb0"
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
