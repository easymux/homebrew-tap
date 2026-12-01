class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.45"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.45/emux-linux-arm64"
    sha256 "f0e06fcc7baf8242da1f9d7768f6836c39e93969f1bb64fe748405025a0778b2"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.45/emux-linux-x86_64"
    sha256 "549875fd7133b1f10ce98f8d4b01d5dc06f5cfd6c888abd1e2f3147a6e2d0623"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
