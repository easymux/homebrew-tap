class Easymux < Formula
  desc "Command line for easymux: open a repo in the app"
  homepage "https://github.com/easymux/easymux"
  version "0.1.58"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.58/easymux-linux-arm64"
    sha256 "f0fc5cb6e852dae791ab1f8e8359ec4e50a3127a4943740b62a55a960eefda22"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.58/easymux-linux-x86_64"
    sha256 "9d8f581183160400762295164fea1db590cf1f877c813171fa5a54d59e4b4728"
  end

  def install
    bin.install Dir["easymux-*"].first => "easymux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/easymux -h 2>&1")
  end
end
