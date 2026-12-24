class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.57"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.57/emux-linux-arm64"
    sha256 "0804eedc010b7cb0c88f4345ae9a4b62757d2a00b7202c5e9831d0e1e9c82ceb"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.57/emux-linux-x86_64"
    sha256 "9364c50f37ad3e2e0ef1dc8227b3a7ddd061a070ff9668f3f0b44ffed8abf594"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
