class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/PfauLabs/jakiri"
  url "https://github.com/PfauLabs/jakiri/releases/download/v0.6.1/jakiri-0.6.1.tar.gz"
  sha256 "452aab5b0512c80ccc16c5dd11fdebc25f92b402c5042cdf2a813689d7a6274f"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]
    (bin/"jakiri").write_env_script libexec/"bin/jakiri", JAKIRI_JAVA_HOME: Language::Java.java_home
  end

  test do
    assert_equal "jakiri #{version}", shell_output("#{bin}/jakiri --version").strip
    assert_match "path is not an existing directory", shell_output("#{bin}/jakiri no-such-command 2>&1", 2)
  end
end
