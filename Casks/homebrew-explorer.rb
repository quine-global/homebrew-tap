cask "homebrew-explorer" do
  version "1.0.3"
  sha256 "daee46dc5b2180cda7ed50ea42edd61fe7d1f73774d78046922e4bd35d85e689"

  url "https://git.quineglobal.com/quine-global/homebrew-explorer/releases/download/v#{version}/Homebrew-Explorer-macos.app.zip"
  name "Homebrew Explorer"
  desc "Browse, install and upgrade Homebrew packages"
  homepage "https://git.quineglobal.com/quine-global/homebrew-explorer.git"

  # The app updates itself (Sparkle), so `brew upgrade` leaves it
  # be unless it's named, or with --greedy.
  auto_updates true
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
