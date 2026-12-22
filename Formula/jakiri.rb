class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/PfauLabs/jakiri"
  url "https://github.com/PfauLabs/jakiri/releases/download/v0.7.0/jakiri-0.7.0.tar.gz"
  sha256 "5c369e55a4585ebeb9bfa937703c10769f6ab9ec0689f5333d5657b94acb30bc"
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
