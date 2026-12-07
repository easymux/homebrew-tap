class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.47"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.47/emux-linux-arm64"
    sha256 "8324f7fc8657ab3199e5762d1508e8a1d67820b4186c18da61ebdfe316c9ce22"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.47/emux-linux-x86_64"
    sha256 "32bc162d036919a7e5c150a9dfce16b86d676c2216cfd8e7aa0ce7f4dcac4d04"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
