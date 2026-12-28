class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.6.0/gokage-0.6.0-darwin-arm64.tar.gz"
      sha256 "177577f61ca4f2ab5468a20cf0035d171c73c692cf29198ed1d4a439315d4aba"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.6.0/gokage-0.6.0-darwin-amd64.tar.gz"
      sha256 "6bc90918a07d67e7fe75626f8cea98e2efbdae1131caa477c01c98e785a51375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.6.0/gokage-0.6.0-linux-arm64.tar.gz"
      sha256 "51117f426c451ec90bd11ec519bcf9a2b114ed084f1d0857b25d22d7bbfd6a8a"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.6.0/gokage-0.6.0-linux-amd64.tar.gz"
      sha256 "f4c75b1990931289814b379a335550a1f132fd871a5449ad758adce9435f29a6"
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
