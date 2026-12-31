cask "homebrew-explorer" do
  version "1.0.1"
  sha256 "b2cdfcc1e46314390e7e8069b2c5954ae6b4d88d06c71ca68bc42ce4c6e4dbd6"

  url "https://git.quineglobal.com/quine-global/homebrew-explorer/releases/download/v#{version}/Homebrew-Explorer-macos.app.zip"
  name "Homebrew Explorer"
  desc "Browse, install and upgrade Homebrew packages"
  homepage "https://git.quineglobal.com/quine-global/homebrew-explorer.git"

  depends_on macos: :monterey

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
