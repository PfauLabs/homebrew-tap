class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.2.0/gokage-0.2.0-darwin-arm64.tar.gz"
      sha256 "dd0d3bfdb0541dff1db6228e637458b716d7cd6613ef6c7965bb2a7c668ca7e9"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.2.0/gokage-0.2.0-darwin-amd64.tar.gz"
      sha256 "b8df9914d8ec8d3bba16bd865c7e8cdf992c437f0e9cdfff0a431f423e3beee1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.2.0/gokage-0.2.0-linux-arm64.tar.gz"
      sha256 "9c2db0fec1833e191782031215c13c79bc2629c4fbf75eb9cc1a004b1f321c27"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.2.0/gokage-0.2.0-linux-amd64.tar.gz"
      sha256 "90af76fabcb6fa01cb179b130c03ac0f330d88006742d64ca6577abf6fb6c7c1"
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
