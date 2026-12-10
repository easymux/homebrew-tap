class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.52"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.52/emux-linux-arm64"
    sha256 "f9605d5d3180a19d4f64f862e7d66610359c2fbae00e589d968ae9df9611bf04"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.52/emux-linux-x86_64"
    sha256 "7ce2ae9795813b6544d53d5772cf3305530d3e6afd9554ef4fa33555a42ac1f4"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
