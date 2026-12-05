cask "quple" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "adcaa470b8b7baaf9f1d4875b29667d632450f512c1e7aa96a06074d7777655f",
         intel: "228677f3618416b526119da867bf55f3de85b6487c17172b8f3b97e292ebee50"

  url "https://git.quineglobal.com/quine-global/quple/releases/download/v#{version}/Quple-#{arch}-apple-darwin.app.zip"
  name "Quple"
  desc "Call other Quine users over Jitsi Meet"
  homepage "https://git.quineglobal.com/quine-global/quple.git"

  # The app updates itself (Sparkle), so `brew upgrade` leaves it
  # be unless asked with --greedy.
  auto_updates true
  depends_on :macos

  app "Quple.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Quple.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.quple.desktop",
  ]
end
