cask "homebrew-explorer" do
  version "1.0.2"
  sha256 "171dbc956efef3f26cc2f972d5e030350cef34a1ed88eb5d33caa958eec5b3eb"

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
