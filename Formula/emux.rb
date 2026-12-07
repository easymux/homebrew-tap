class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.48"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.48/emux-linux-arm64"
    sha256 "674079783cdce65823f145261e62eee942a8539bc1e01acda698f06b3f49f5b6"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.48/emux-linux-x86_64"
    sha256 "05be468756cd1bbde0d77ef20a288732c434cf2d5a27402de55f83cc451f277a"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
