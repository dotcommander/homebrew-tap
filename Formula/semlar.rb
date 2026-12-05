class Semlar < Formula
  desc "Search code and documents with cited source excerpts"
  homepage "https://github.com/dotcommander/semlar"
  url "https://github.com/dotcommander/semlar/releases/download/v0.8.1/semlar-0.8.1-macos-aarch64.tar.gz"
  sha256 "ca8bde970c154b5bba22ddfccf73babd0b0ad884493286d3c3d45e03f47c905d"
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
