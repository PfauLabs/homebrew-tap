class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.0/gokage-0.1.0-darwin-arm64.tar.gz"
      sha256 "3693f1bc807abc7d81e44e5c96a43620a198f53a40094e5493bc8efa7a8c0a43"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.0/gokage-0.1.0-darwin-amd64.tar.gz"
      sha256 "c9f46f3b996770937df91898e33b6741483498dcb11749b5bcd85dc4bc55f7a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.0/gokage-0.1.0-linux-arm64.tar.gz"
      sha256 "10b7a08d6fbf9d14e77462ebbb40fd1b7b50409b62b74c09c8be0b93e35b863e"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.0/gokage-0.1.0-linux-amd64.tar.gz"
      sha256 "1022487c0b8c413933f332a6393455e14ba0581ad277ca524f7b9cc0a69ad3e9"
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
