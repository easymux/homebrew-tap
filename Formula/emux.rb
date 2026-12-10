class Emux < Formula
  desc "Command line for emux: open a repo in the app"
  homepage "https://github.com/easymux/homebrew-tap"
  version "0.1.54"
  license :cannot_represent

  depends_on :linux

  on_arm do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.54/emux-linux-arm64"
    sha256 "5762a0b40e9d97b6af488fe8c2f73eb1a825efe8fec8d185e147de937f698985"
  end
  on_intel do
    url "https://github.com/easymux/homebrew-tap/releases/download/v0.1.54/emux-linux-x86_64"
    sha256 "9abcffcf29256323d46080a58cb8b881b9e40236b145dcfc1d2c1b28393b0411"
  end

  def install
    bin.install Dir["emux-*"].first => "emux"
  end

  test do
    assert_match "usage", shell_output("#{bin}/emux -h 2>&1")
  end
end
