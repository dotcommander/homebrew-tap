class Semlar < Formula
  desc "Search code and documents with cited source excerpts"
  homepage "https://github.com/dotcommander/semlar"
  url "https://github.com/dotcommander/semlar.git",
      tag: "v0.10.0",
      revision: "90f2fc73fd3252521912a8fd9b1eae47f751dd67"
  license "MIT"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "cargo", "install", "--bin", "semlar", *std_cargo_args
  end

  test do
    source = "if attempts >= max_attempts:\n    break\n"
    (testpath/"worker.py").write(source)
    assert_equal "worker.py:1-2\n#{source}", shell_output("#{bin}/semlar ask 'When do retries stop?'")
  end
end
