class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.12.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.1/korsai-0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "0e2ab3a44fa1dbd95c93a974f6ce530555ad2878b940ca9e7b6601359d45cfe5"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.1/korsai-0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "1508560f92997a9fd4c7b7edb87c25fa6ce20a646bc29b62cca4c20eb1f4a79c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.1/korsai-0.12.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d793215b019dad8ff90e551880bbde255989f4cdc9d3f6f70f93e48c2ce14692"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.12.1/korsai-0.12.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9a6432658caa4a2f7a2083b78ad7ca514d146eeb9625222d5034bee43eef668"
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
