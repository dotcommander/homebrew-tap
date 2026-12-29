class Yo < Formula
  desc "Single-binary coding agent with strict path guard, Git checkpoints, and ACP"
  homepage "https://github.com/dotcommander/yo"
  # Defer the credential until download so formula metadata never contains it.
  token_var = ENV.key?("HOMEBREW_YO_GITHUB_TOKEN") ? "HOMEBREW_YO_GITHUB_TOKEN" : "HOMEBREW_GITHUB_API_TOKEN"
  url "https://codeload.github.com/dotcommander/yo/legacy.tar.gz/a3b385d0e19bcb999f3d6c83bb0587aae6015afb",
      headers: ["Authorization: Bearer {{HOMEBREW_DEFERRED_ENV:#{token_var}}}"]
  version "0.4.0"
  sha256 "7445cdfa6f0ee8b71e610c72f64ece1a8e31b6610eb81d106a5b8c3622f6dc0e"
  head "https://github.com/dotcommander/yo.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = "-s -w -X github.com/dotcommander/yo/internal/cli.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/yo"
  end

  test do
    assert_match "Usage: yo", shell_output("#{bin}/yo --help")
    assert_match "yo #{version}", shell_output("#{bin}/yo --version")
  end
end
