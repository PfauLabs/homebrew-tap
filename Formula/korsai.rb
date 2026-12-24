class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.20.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.20.0/korsai-0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "8206e66c561aaa616bb64b5d6735686edc5a758166dbe9586aa9ed8aa3aa0b37"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.20.0/korsai-0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed002207ab620a055f8d946f1877e8fb190df05f57e3b047b6bb182dc4adb06b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.20.0/korsai-0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "020c7869713a1ae2a1c3f0ff21e2db41fe52474cb2aa63e187285190dad6f7bc"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.20.0/korsai-0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f53bf2c0377ad4667e71cb965f7fe1910d50c3188ba1bec0092c3b6eff529b88"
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
