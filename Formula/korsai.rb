class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.24.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.24.0/korsai-0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "95e9472443c08eb3173a993ab3937e7fe6d490cb1c90feb4f240083c9fd2350e"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.24.0/korsai-0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "617ab47bf8f6faf73cc65b4081d484e9c90e15f0373fb8d7083c517b2377b714"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.24.0/korsai-0.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8ead12ae60751492a5d1c92878d73c09b0e2ede25229173af90abca25689646"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.24.0/korsai-0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2faeb4510de6eb270f5b179309230715a5bb8df61b95acba1fb34a4119fe3153"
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
