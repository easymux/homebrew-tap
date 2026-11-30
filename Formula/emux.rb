class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.42"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.42/emux-linux-arm64"
    sha256 "044a5251ab8fb5de0bd7f0ebeec5496316e8cddcf60d28a6f2e03f60718a5e9e"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.42/emux-linux-x86_64"
    sha256 "d7a73e6b3125f752f2ecc317876104dbf6e6ef2c01a9d060302b010c339c129d"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
