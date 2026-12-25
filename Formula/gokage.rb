class Gokage < Formula
  desc "Whole-module Go linter against AI slop"
  homepage "https://github.com/PfauLabs/gokage"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.2/gokage-0.1.2-darwin-arm64.tar.gz"
      sha256 "b5ac5316fe191562145cd33f6d8546ad565447bd620d43ea8c0099b3b11614e5"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.2/gokage-0.1.2-darwin-amd64.tar.gz"
      sha256 "8b9a1109349ee115aa08ac6360c01d879695e161f8b00d46546f9d2eec630059"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.2/gokage-0.1.2-linux-arm64.tar.gz"
      sha256 "7e852c475535b8af52a70c40c38c240837ab52be7976002e0465b96dc67dd10e"
    end
    on_intel do
      url "https://github.com/PfauLabs/gokage/releases/download/v0.1.2/gokage-0.1.2-linux-amd64.tar.gz"
      sha256 "f741c89fd9ccb68f44e7daa12a628a23385db104e71cc35656bb11c24d0f4312"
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
