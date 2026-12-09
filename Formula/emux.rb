class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.51"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.51/emux-linux-arm64"
    sha256 "c7d52ebf5a9d14204a105998a6decfaeb59c8cdae5ae4d75af51bc2c81c42ca7"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.51/emux-linux-x86_64"
    sha256 "e07e18586bf1b36f977cdbaff2fa30619854c60d9e3f9d3b8b04e9ddafbbde9a"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
