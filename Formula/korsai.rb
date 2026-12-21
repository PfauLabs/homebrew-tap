class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.13.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.13.0/korsai-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0a75d3505384ba26c153a7b31a8ec51dc562e10fd848041086777fa2853282f"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.13.0/korsai-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d28ddc52194c8f5d501d4ff1d85eef1984fa51aad3f1f991d2993c9bea8823e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.13.0/korsai-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd7835952e27107e00d446c310126f3b04a7abcf5b4759bf5566f4867332be1e"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.13.0/korsai-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecc1332f8bd80093f6a38ca39d76d27fcefead0fd8cb89cd7453dd30975a4129"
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
