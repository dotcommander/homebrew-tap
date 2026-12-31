class Yo < Formula
  desc "Single-binary coding agent with strict path guard, Git checkpoints, and ACP"
  homepage "https://github.com/dotcommander/yo"
  # Defer the credential until download so formula metadata never contains it.
  token_var = ENV.key?("HOMEBREW_YO_GITHUB_TOKEN") ? "HOMEBREW_YO_GITHUB_TOKEN" : "HOMEBREW_GITHUB_API_TOKEN"
  url "https://codeload.github.com/dotcommander/yo/legacy.tar.gz/41b410a334727988526a8a804db508a614bd5dc2",
      headers: ["Authorization: Bearer {{HOMEBREW_DEFERRED_ENV:#{token_var}}}"]
  version "0.8.0"
  sha256 "09e35417e113cc077dd3ab21fed3746141307c4a48e2b61eca207bc4b09dff49"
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
