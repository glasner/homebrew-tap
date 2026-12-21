require_relative "../lib/private_strategy"

class Tsk < Formula
  desc "Workflow chat and task coordination in Rex"
  homepage "https://github.com/glasner/tsk"
  version "0.0.5"
  license "MIT"

  on_arm do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/917180645",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "7a468653aeb6eb8cc5d0de2fa88ff730d74414b89204e8f0e55d2b4cb48e8d08"
  end

  on_intel do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/917179151",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "0c94c01a4784442e2a62943c2844daf84e0358bc41e263d9b2e8c1c661d1eea5"
  end

  depends_on :macos

  def install
    bin.install "tsk"
  end

  test do
    assert_equal "tsk v0.0.5 716e5a80d357e156d8d7d315df02ddacd527bd75", shell_output("#{bin}/tsk version").strip
  end
end
