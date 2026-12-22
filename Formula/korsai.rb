class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.15.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.15.0/korsai-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "219964570756babe2f6ef1902b798304557472799319879ab25093ede3794989"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.15.0/korsai-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "c3e18b02daf41cb790801a32d21f9a0a8bfa144c0dc5fbbe817c44344a75f7f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.15.0/korsai-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2588cb943bbfb0b642b4f5d669e7ce4f3ad7d28fa294d0f23c667ddd2eac6bd"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.15.0/korsai-0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e89c4e5fc3314e6c930ecd911e025bc937402e6646a5d2ff1d19ff93624e1a92"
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
