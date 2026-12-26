class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.3.0/gokage-0.3.0-darwin-arm64.tar.gz"
      sha256 "91fd077a9a3eb1a3be55ee6808d357fd5a61c91a7559d0dac9fd5c10a3194e58"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.3.0/gokage-0.3.0-darwin-amd64.tar.gz"
      sha256 "6c6c4eb29cc8cbe1bb4d95c69dd5286261f74af1f18bfbaa4de6d784aa180dd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.3.0/gokage-0.3.0-linux-arm64.tar.gz"
      sha256 "182b4e7688d1eac61cf38bb1a7eb5519588cf9e67ba170e973e955723f38cbe9"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.3.0/gokage-0.3.0-linux-amd64.tar.gz"
      sha256 "d3314e21655897d9e193a79e776c3d11a6bd30f797445eb63cacad4c6c392da3"
    end
  end

  def install
    bin.install "gokage"
  end

  def caveats
    <<~TEXT
      gokage runs the go command. If you do not have Go yet:
        brew install go
    TEXT
  end

  test do
    assert_match "gokage #{version}", shell_output("#{bin}/gokage --version")
  end
end
