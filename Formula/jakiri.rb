class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/PfauLabs/jakiri"
  url "https://github.com/PfauLabs/jakiri/releases/download/v0.8.0/jakiri-0.8.0.tar.gz"
  sha256 "cd5302af221ddf65bb672a6d4d2a9493359b98fd25c22e1cd3810bae02b66c7d"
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
