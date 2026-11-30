class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.40"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.40/emux-linux-arm64"
    sha256 "617637e9d24888b15b67fa3e48919c1f976850ab8b6c6ffccafa000f5cdd2fc2"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.40/emux-linux-x86_64"
    sha256 "68f2b60f1b0cac5bbb940f345ebcf6c9d65cc1f9f8908712e38f03e360aa3af8"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
