class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.44"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.44/emux-linux-arm64"
    sha256 "f0e19cffdb561938d832354f312ee308fd931983e10536984aa311eca953f891"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.44/emux-linux-x86_64"
    sha256 "360d3059454083d08afabc94a015ff17aff115eb81903fa43b7c5a1a1aac60a0"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
