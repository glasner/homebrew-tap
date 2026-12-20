require_relative "../lib/private_strategy"

class Tsk < Formula
  desc "Workflow chat and task coordination in Rex"
  homepage "https://github.com/glasner/tsk"
  version "0.0.4"
  license "MIT"

  on_arm do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/907513115",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "736b54cc094296a048870a70d334247f3156bae2ff7dc9f03057c3de3b6bba17"
  end

  on_intel do
    url "https://api.github.com/repos/glasner/tsk/releases/assets/907511779",
        using:   GitHubPrivateRepositoryReleaseDownloadStrategy,
        headers: ["Accept: application/octet-stream"]
    sha256 "c89fa23e097c5d8d2b9437835d92d520cf4041122137709aff3cf9337ba5a875"
  end

  depends_on :macos

  def install
    bin.install "tsk"
  end

  test do
    assert_equal "tsk v0.0.4 6cd581a0d66df1cf7410641df336fafdedcc22f7", shell_output("#{bin}/tsk version").strip
  end
end
