class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.55"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.55/emux-linux-arm64"
    sha256 "4c6023601d122756c1a930b6b0b110e1245b5d292ea0c02a98f9c1e0520adf91"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.55/emux-linux-x86_64"
    sha256 "7749183f15afce5a9de0a2d926ec2d1c5444aef793858357675fcb0a53a86b87"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
