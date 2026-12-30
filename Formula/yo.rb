class Yo < Formula
  desc "Single-binary coding agent with strict path guard, Git checkpoints, and ACP"
  homepage "https://github.com/dotcommander/yo"
  # Defer the credential until download so formula metadata never contains it.
  token_var = ENV.key?("HOMEBREW_YO_GITHUB_TOKEN") ? "HOMEBREW_YO_GITHUB_TOKEN" : "HOMEBREW_GITHUB_API_TOKEN"
  url "https://codeload.github.com/dotcommander/yo/legacy.tar.gz/84c1d55cf0b5deeefbe6d718e77ddd980550d44b",
      headers: ["Authorization: Bearer {{HOMEBREW_DEFERRED_ENV:#{token_var}}}"]
  version "0.5.0"
  sha256 "b950d0a16354b6296bbe6da80a2ba165271d200dd668835b3be32cee5c018672"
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
