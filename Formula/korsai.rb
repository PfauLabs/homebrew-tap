class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.22.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.22.0/korsai-0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "c7da2bec1a35ece6d1c5384b8c839d55b238800c1c4ec0e5ec3c101b097779e3"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.22.0/korsai-0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "32a38c5db589280443822367f26bb2194c1ff8bc13c6718e27a7a3ff9b82e9fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.22.0/korsai-0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "125d8b786f9824df634649f941b100b226203a9ee978fd3718c601e2644de8bc"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.22.0/korsai-0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc6b5bb88c05e5da7b751e0b166b96304b6c50069c18bf3740a6bb218bb5f677"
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
