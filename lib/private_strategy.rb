# frozen_string_literal: true

require "download_strategy"

# Download strategy for release assets hosted in a private GitHub repository.
# Reads HOMEBREW_GITHUB_API_TOKEN from the environment at fetch time so `brew tap`
# and `brew info` still work without a token.
class GitHubPrivateRepositoryReleaseDownloadStrategy < CurlDownloadStrategy
  def fetch(timeout: nil, **options)
    token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s.strip
    if token.empty?
      raise CurlDownloadStrategyError,
            "HOMEBREW_GITHUB_API_TOKEN is required to download private release assets.\n" \
            "If you have the GitHub CLI (gh) signed in, run:\n" \
            "  HOMEBREW_GITHUB_API_TOKEN=$(gh auth token) brew install #{install_target}\n" \
            "Without gh, create a GitHub personal access token with Contents: read on\n" \
            "the glasner/tsk repository (https://github.com/settings/personal-access-tokens),\n" \
            "then run:\n" \
            "  HOMEBREW_GITHUB_API_TOKEN=<your-token> brew install #{install_target}"
    end

    headers = Array(meta[:headers]).reject { |h| h.match?(/\A\s*Authorization:/i) }
    headers << "Accept: application/octet-stream" unless headers.any? { |h| h.match?(/\A\s*Accept:/i) }
    headers << "Authorization: Bearer #{token}"
    meta[:headers] = headers

    super
  end

  private

  # The formula being installed (tsk or tsk-rc), so the hint repeats the right command.
  # Homebrew passes the formula name as the download name of its main resource.
  def install_target
    formula = name.to_s
    formula = "tsk" unless formula.match?(/\Atsk(-rc)?\z/)
    "glasner/tap/#{formula}"
  end
end
