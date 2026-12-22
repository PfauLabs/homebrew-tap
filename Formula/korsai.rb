class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.16.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.16.0/korsai-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "1a8fc74883da90b1d5674387c59ad87a391ed92bbc034178e1adae55afb39dbe"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.16.0/korsai-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "c10ca56c0a712045980148f3d4469445325ce3d80dc0b6c57decd83196616a68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.16.0/korsai-0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1df84fe1bc5350e24eba360749078cc627cea7cb7ccbd7d3cc949feacad12395"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.16.0/korsai-0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ebd64a44e40f5ef245ad21022f641fd3d4837871ef2fb9777fd6176516f2c9c"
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
