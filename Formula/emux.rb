class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.53"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.53/emux-linux-arm64"
    sha256 "736ac8c9a9815b10304757db61ce64c620c74eebb79988c5cc1c7f75e382a8f9"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.53/emux-linux-x86_64"
    sha256 "6221c04e738fe7ee1c56fccf1a88bdec24d562bd7c1a95bcb2318d8771a90f8c"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
