class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.43"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.43/emux-linux-arm64"
    sha256 "642ef425b0ea24e77cc2e5a2b65b8558e03eeb3c699fb25ce77243f229942459"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.43/emux-linux-x86_64"
    sha256 "645a813de5841bcf70b708a85aeb9f4862f6b78dc165f99d34bf42ce551b4e2e"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
