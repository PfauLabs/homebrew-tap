class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.25.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.1/korsai-0.25.1-aarch64-apple-darwin.tar.gz"
      sha256 "d6c18c76c2b7c4f29599d1f0f6605286ec3518bda2f649cec2204566d0875f02"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.1/korsai-0.25.1-x86_64-apple-darwin.tar.gz"
      sha256 "ec597b75013f91c6256810caa69694ae88282285abf1cc11d99a4aa2ae4fbb06"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.1/korsai-0.25.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2fdefcbeea179a9a9d3808a8c820b502026c876197edd976cc573c221eb40a5"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.25.1/korsai-0.25.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88113fce92bed1de54effb30f8afebc7a13fe2e6c0965766b20dd1b35bddec07"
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
