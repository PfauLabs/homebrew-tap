class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.1/gokage-0.4.1-darwin-arm64.tar.gz"
      sha256 "07acebc42e844b318128f0d242884b3639fb79c8650765d58d96309b9f05daea"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.1/gokage-0.4.1-darwin-amd64.tar.gz"
      sha256 "619e0ea7ade25fcc3304b6d4b8c4065585a99d3e2c719adba477f60612466623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.1/gokage-0.4.1-linux-arm64.tar.gz"
      sha256 "35c82b5100bb16d042619518c4d5e9f7fbf3c169d3c7904e761cb53776dce87a"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.1/gokage-0.4.1-linux-amd64.tar.gz"
      sha256 "1881e1e69aa87c08601175b7740a5e402c61ad5291e712112937a16587af9e9d"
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
