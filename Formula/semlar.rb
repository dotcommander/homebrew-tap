class Semlar < Formula
  desc "Search code and documents with cited source excerpts"
  homepage "https://github.com/dotcommander/semlar"
  url "https://github.com/dotcommander/semlar/releases/download/v0.8.0/semlar-0.8.0-macos-aarch64.tar.gz"
  sha256 "a1b1ef0d4ad5eb81f089689ed8a1252eb08f314306d419a000c35f58d8b0c75a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "semlar"
  end

  test do
    source = "if attempts >= max_attempts:\n    break\n"
    (testpath/"worker.py").write(source)
    assert_equal "worker.py:1-2\n#{source}", shell_output("#{bin}/semlar ask 'When do retries stop?'")
  end
end
