class Jskill < Formula
  desc "Retrieve, inspect, and invoke local skills and knowledge"
  homepage "https://github.com/dotcommander/jskill"
  # Defer the credential until download so formula metadata never contains it.
  token_var = ENV.key?("HOMEBREW_JSKILL_GITHUB_TOKEN") ? "HOMEBREW_JSKILL_GITHUB_TOKEN" : "HOMEBREW_GITHUB_API_TOKEN"
  url "https://codeload.github.com/dotcommander/jskill/legacy.tar.gz/4a1b7fb176a6c19b3cda6b4c4eec542e48a953ce",
      headers: ["Authorization: Bearer {{HOMEBREW_DEFERRED_ENV:#{token_var}}}"]
  version "0.12.0"
  sha256 "e293833d77f78c1698a8060743a826a69eb4120d6888ac97cd955948887fb135"
  head "https://github.com/dotcommander/jskill.git", branch: "main"
  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = "-s -w -X github.com/dotcommander/jskill/internal/app.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/jskill"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/jskill --help")
    assert_match "jskill list", shell_output("#{bin}/jskill list --help")
  end
end
