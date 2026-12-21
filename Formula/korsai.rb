class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.14.2"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.2/korsai-0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "843d6b31cd8f9582616e2669caca413a12c9884b6fa4f37e8680b22bbc2c41b0"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.2/korsai-0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "6567a62968437ef32c037ca0cf131dd4c5b26e3ffd8ccef2466423ea6764867a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.2/korsai-0.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b6ca213b372ac237d87e4d7bbb7df3d5d22c29f06ca4689d3caa10b1bbbb86c"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.2/korsai-0.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f007a69b17eb34f9036ae2ae3b5985e50b37d782a6306c14db931c74bbcda6c1"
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
