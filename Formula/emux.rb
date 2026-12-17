class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.56"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.56/emux-linux-arm64"
    sha256 "5ebccdae8f37e14970571a3f372b4b34dd484864f780e9be33f76d547c7acb8a"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.56/emux-linux-x86_64"
    sha256 "30c6f970b3cc6580a066ed2fbb9b233a957129ab861c915bfac35a907858a061"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
