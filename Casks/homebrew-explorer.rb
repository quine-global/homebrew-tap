cask "homebrew-explorer" do
  version "1.0.4"
  sha256 "9bd04fe4f750d0b05b4f64eb94d27ebb82f34698d5dc66dba4a0b8caf7be0738"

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

  # com.philippeterson was the app's ID up to 1.0.3.
  zap trash: [
    "~/Library/Caches/com.quineglobal.homebrew-explorer",
    "~/Library/HTTPStorages/com.quineglobal.homebrew-explorer",
    "~/Library/Preferences/com.philippeterson.homebrew-explorer.plist",
    "~/Library/Preferences/com.quineglobal.homebrew-explorer.plist",
    "~/Library/Saved Application State/com.philippeterson.homebrew-explorer.savedState",
    "~/Library/Saved Application State/com.quineglobal.homebrew-explorer.savedState",
  ]
end
