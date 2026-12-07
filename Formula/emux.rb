class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.49"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.49/emux-linux-arm64"
    sha256 "bcd13142c348b56ee196f3a45664d298972bab8ee822da59b5583718fab1463b"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.49/emux-linux-x86_64"
    sha256 "406c7ca42f26f98e5d943a7ce095f7a3396f436de5a1ea0eeafeffdc303e5a13"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
