cask "homebrew-explorer" do
  version "1.0.0"
  sha256 "9e8535744400423dca5ca018cfca33378c03e939ac1a81a288e4ae1c6f9f586c"

  url "https://git.quineglobal.com/quine-global/homebrew-explorer/releases/download/v#{version}/Homebrew-Explorer-macos.app.zip"
  name "Homebrew Explorer"
  desc "Browse, install and upgrade Homebrew packages"
  homepage "https://git.quineglobal.com/quine-global/homebrew-explorer"

  depends_on macos: ">= :monterey"

  app "Homebrew Explorer.app"

  # Only ad-hoc signed: without this, Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Homebrew Explorer.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.philippeterson.homebrew-explorer.plist",
    "~/Library/Saved Application State/com.philippeterson.homebrew-explorer.savedState",
  ]
end
