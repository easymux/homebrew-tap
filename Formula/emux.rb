class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.50"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.50/emux-linux-arm64"
    sha256 "f408047d1a2d6b95f53a21ad6c3ef1dab6fe5d17738a55589f338117effc4363"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.50/emux-linux-x86_64"
    sha256 "28cd8be13b0e35ab894535dd2a12600c672654514d8f8fc998edf6f017643010"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
