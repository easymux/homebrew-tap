cask "easymux" do
  arch arm: "arm64", intel: "x64"

  version "0.1.58"
  sha256 arm:   "be8eefc5221e295ed89a9efee6ccb2f2efa7a90ed5c5282fb18085afadb8a77b",
         intel: "6ba2a64aae7e5d2906bd154f22378aa43334d362e1f125358e1330a3520a860d"

  url "https://github.com/easymux/homebrew-tap/releases/download/v#{version}/easymux-#{version}-#{arch}.zip"
  name "easymux"
  desc "Multiplexing for coding agents"
  homepage "https://github.com/easymux/easymux"

  depends_on macos: :ventura

  app "easymux.app"
  binary "#{appdir}/easymux.app/Contents/Resources/bin/easymux-darwin-#{arch}", target: "easymux"

  caveats <<~EOS
    easymux is not notarized by Apple, so macOS blocks it on first launch.
    Lift the quarantine once:

      xattr -dr com.apple.quarantine /Applications/easymux.app

    Or open System Settings > Privacy & Security and click "Open Anyway".
  EOS

  zap trash: [
    "~/Library/Application Support/easymux",
    "~/Library/Application Support/emux",
    "~/Library/Preferences/dev.easymux.app.plist",
    "~/Library/Preferences/dev.easymux.emux.plist",
    "~/Library/Saved Application State/dev.easymux.app.savedState",
    "~/Library/Saved Application State/dev.easymux.emux.savedState",
  ]
end
