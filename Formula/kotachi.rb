class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/PfauLabs/kotachi"
  url "https://github.com/PfauLabs/kotachi/releases/download/v0.11.0/kotachi-0.11.0.tar.gz"
  sha256 "56a7628521cde8db5e49231d06f660961139baf9935ab232cb226eef1b1a1632"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]
    (bin/"kotachi").write_env_script libexec/"bin/kotachi", KOTACHI_JAVA_HOME: Language::Java.java_home
  end

  test do
    assert_equal "kotachi #{version}", shell_output("#{bin}/kotachi --version").strip
    assert_match "unknown command or path", shell_output("#{bin}/kotachi no-such-command 2>&1", 2)
  end
end
