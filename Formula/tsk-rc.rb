require_relative "../lib/private_strategy"

class TskRc < Formula
  desc "Workflow chat and task coordination in Rex"
  homepage "https://github.com/glasner/tsk"
  version "0.0.7-rc.1"
  license "MIT"

  on_arm do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/984765394",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "0f66429afd42b2219a0d4b9d9cef5de134f680ecf90560cf2431c0aee0c021ea"
  end

  on_intel do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/984763084",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "7ca35380954624e006999bd6f21ef2d238e443a721a6cb78b7e1b9430292fb67"
  end

  depends_on :macos

  conflicts_with "tsk", because: "both install the tsk binary"

  def install
    bin.install "tsk"
  end

  test do
    assert_equal "tsk v0.0.7-rc.1 833d97862932ab1120bc9e1654cd6e78338e85f6", shell_output("#{bin}/tsk version").strip
  end
end
