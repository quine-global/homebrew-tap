cask "pippin" do
  version "0.2.0-q-canary.1"
  sha256 "a2fd9ae0bd5fb129cbe25cb3c4409e96876bf060f58ad0b11a8a13da1c6fc191"

  url "https://git.quineglobal.com/quine-global/pippin/releases/download/v#{version}/Pippin-aarch64-apple-darwin.app.zip"
  name "Pippin"
  desc "Client for macOS High Performance Screen Sharing"
  homepage "https://git.quineglobal.com/quine-global/pippin"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Pippin.app"
  binary "#{appdir}/Pippin.app/Contents/MacOS/pippin"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pippin.app"]
  end

  zap trash: "~/.local/state/pippin"
end
