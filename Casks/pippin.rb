cask "pippin" do
  version "0.2.1-q"
  sha256 "67a6d90aa1bdc907ab7848caaa3c615b46283850885991634945889dbead103c"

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
