class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.14.3"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.3/korsai-0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "951856b63d4fa06ce53e114e70ae20d9cbdfde7e21ea60fa32d900494281bc68"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.3/korsai-0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "adf95244e3707a9de6403cd810214c028a0a819a4fbe1a108e364e854a873cad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.3/korsai-0.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7e399a1f1e8b8862fe61aa0081d60fc30640d95ff7d256765e931c6930f9d37"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.14.3/korsai-0.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "228e54d0347eb0d814e9467a59bfd37cb770fbcea96b55ee84205e674115d7ad"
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
