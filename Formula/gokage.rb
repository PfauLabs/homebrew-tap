class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.5.0/gokage-0.5.0-darwin-arm64.tar.gz"
      sha256 "617ac7ceca837f51ca424277c59136dddd22169e9c5f9d0dcc59c1951a281c0d"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.5.0/gokage-0.5.0-darwin-amd64.tar.gz"
      sha256 "fa2f6c914f465743eb12bf0fbca68eea13944297f70b4b69086c6e1ee956575b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.5.0/gokage-0.5.0-linux-arm64.tar.gz"
      sha256 "d014953ad1d3266ff4f6f0a84085335dbe0cfde7278719375c7e00af58dce94f"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.5.0/gokage-0.5.0-linux-amd64.tar.gz"
      sha256 "959e105359080e8c45c22499cc0ad598700768bea4060288104e9c5edf29ce42"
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
