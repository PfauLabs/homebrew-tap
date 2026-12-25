class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.21.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.1/korsai-0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "c37bf693f52b75c33b2aa0e3d645a4744158d373125c52673f24761ae17078fc"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.1/korsai-0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "36af63e49a1c9b6875c25438fc9caa5fdce857ce075101ff4cdc66499bf6f50e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.1/korsai-0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32cfc3654bb1d10ded0584acd421f429044d8c9916304a3ed511aebcdf2162fa"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.21.1/korsai-0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0ea9f65253c4fbb401e76288c5b303e4e04af0359b43dd3fdfb41065cd8cc60"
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
