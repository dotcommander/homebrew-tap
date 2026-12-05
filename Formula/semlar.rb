class Semlar < Formula
  desc "Search code and documents with cited source excerpts"
  homepage "https://github.com/dotcommander/semlar"
  url "https://github.com/dotcommander/semlar/releases/download/v0.9.0/semlar-0.9.0-macos-aarch64.tar.gz"
  sha256 "b9409717f00495fdac8fedc3b5ad6aef60c9bd83edc4510058a6ccddd2ccad90"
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
