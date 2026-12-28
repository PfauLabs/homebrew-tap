class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.7.0/gokage-0.7.0-darwin-arm64.tar.gz"
      sha256 "50b0e6bf6e2af927ba4922817b8c8b549db064cfaf455baf2dd0ab53e989843a"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.7.0/gokage-0.7.0-darwin-amd64.tar.gz"
      sha256 "109eb5b1930a396e9c560b127485e0174bfb2ff8022c5ab715cb11ca6cdf906a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.7.0/gokage-0.7.0-linux-arm64.tar.gz"
      sha256 "eef20e2ab4efc8b48048af03c940bd9304db1c6efb7af9fd66d302810e475094"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.7.0/gokage-0.7.0-linux-amd64.tar.gz"
      sha256 "f063dbbf766f32e93e72abcb97ced08d0211ab3c9f7ea3615ed5d04eda7005c1"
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
