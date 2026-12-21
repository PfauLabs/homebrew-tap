class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.14.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.0/korsai-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "7215836fbcfb7ac525dbfea9b3c4fb32a36a4c9d000d0a20649005fe099968dd"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.0/korsai-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "2ef684153f051a4d222d078bc4e12232976c52a867fa68350c24bca2f48a6180"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.0/korsai-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8317920a93eeb1caa85235074dbd341aff391c80b679a0fbdb697bef993e6d6"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.0/korsai-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2a18bff8d13b3553d755662f781db338b34af6220d4c461c97ab25cc1421ee4"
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
