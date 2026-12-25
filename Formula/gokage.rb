class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.1/gokage-0.1.1-darwin-arm64.tar.gz"
      sha256 "e92e2c0b76e1bf648ebbfc6a76ab5d80b1cc00bacb12d26ed1a32c0caaa1437b"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.1/gokage-0.1.1-darwin-amd64.tar.gz"
      sha256 "98b4be0cd508187ec9703c2094bf7a6d5780f99717d031442fdadec1ea892a8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.1/gokage-0.1.1-linux-arm64.tar.gz"
      sha256 "ff77d4d44e661013e11809cfacdda84073043c510dad82267c688d5d9022e5bd"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.1/gokage-0.1.1-linux-amd64.tar.gz"
      sha256 "2a741209db24a616d664871e3c8d452f21ee7eaa8e7224c2cf88301f223188ef"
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
