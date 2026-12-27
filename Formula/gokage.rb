class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.0/gokage-0.4.0-darwin-arm64.tar.gz"
      sha256 "294f4fcada4a0cc6c92000008f2a7c6f103f429e8de7cf147f0a842efa09945d"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.0/gokage-0.4.0-darwin-amd64.tar.gz"
      sha256 "901ac868f0987b1fedd2bb273bf6f6f6fa4aaa33e0e3cbc5ff8875da9932c045"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.0/gokage-0.4.0-linux-arm64.tar.gz"
      sha256 "5c37c7ff77bd9a505edbe7b05596cc03be528b3ef51dfb6d6744ccbe81c810a9"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.4.0/gokage-0.4.0-linux-amd64.tar.gz"
      sha256 "e46a22be999bb17713cb16d40b8b530bb9c4150967d335539ab14ef6afb8556b"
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
