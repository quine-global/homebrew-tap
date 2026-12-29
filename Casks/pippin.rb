cask "pippin" do
  version "0.2.2-q"
  sha256 "e4d8b9684f1da22e1c7127cc74cf0c30eb633bfb1cbc8da41d46cdf1988bd748"

  url "https://git.quineglobal.com/quine-global/pippin/releases/download/v#{version}/Pippin-aarch64-apple-darwin.app.zip"
  name "Pippin"
  desc "Client for macOS High Performance Screen Sharing"
  homepage "https://git.quineglobal.com/quine-global/pippin.git"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Pippin.app"
  binary "#{appdir}/Pippin.app/Contents/MacOS/pippin"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pippin.app"]
  end

  zap trash: "~/.local/state/pippin"
end
