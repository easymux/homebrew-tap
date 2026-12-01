class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.46"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.46/emux-linux-arm64"
    sha256 "d555b0903d376867c727ac0ac5d61a8422cba2b334c47583f1a78b4fece63f29"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.46/emux-linux-x86_64"
    sha256 "339bb0e8c16a6a2e3a8f9266ddbaa90e6eed2cec8ce1234bcc38ca09338bc076"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
