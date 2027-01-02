class Yo < Formula
  desc "Single-binary coding agent with strict path guard, Git checkpoints, and ACP"
  homepage "https://github.com/dotcommander/yo"
  # Defer the credential until download so formula metadata never contains it.
  token_var = ENV.key?("HOMEBREW_YO_GITHUB_TOKEN") ? "HOMEBREW_YO_GITHUB_TOKEN" : "HOMEBREW_GITHUB_API_TOKEN"
  url "https://codeload.github.com/dotcommander/yo/legacy.tar.gz/607bc73d9baa749d11ba19e4004b2eb1f1d1ca8e",
      headers: ["Authorization: Bearer {{HOMEBREW_DEFERRED_ENV:#{token_var}}}"]
  version "0.12.0"
  sha256 "ad6d68a944990ab857b1e5435b87a29b1a4608f75ecfefd03067576e88e23b9d"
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
