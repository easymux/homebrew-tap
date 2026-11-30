class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.41"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.41/emux-linux-arm64"
    sha256 "d29f11abc2edfd2ce41b97683e170aae8ee63cd469f6d9fc0d5bfe3bd65e3bd2"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.41/emux-linux-x86_64"
    sha256 "4dedce74ca0c2d6ee2e974c05f9b3f78003c5208b33da04dbc543f36a5f0569a"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
