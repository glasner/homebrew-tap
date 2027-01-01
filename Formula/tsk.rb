require_relative "../lib/private_strategy"

class Tsk < Formula
  desc "Workflow chat and task coordination in Rex"
  homepage "https://github.com/glasner/tsk"
  version "0.0.6"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://api.github.com/repos/glasner/tsk/releases/assets/960052119",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "7f6432403d67f577b26a7c30e580df2f7efe550327ef45697150b630c7c29d96"
  else
    url "https://api.github.com/repos/glasner/tsk/releases/assets/960050261",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "bd575552c33965b662d7bf76cc5eec9cf4346e1b6221ffc5447a37f40fded89e"
  end

  depends_on :macos

  conflicts_with "tsk-rc", because: "both install the tsk binary"

  def install
    bin.install "tsk"
  end

  test do
    assert_equal "tsk v0.0.6 8bc8f1ca876b8a783c1cf0370f946ad7abfe01ed", shell_output("#{bin}/tsk version").strip
  end
end
