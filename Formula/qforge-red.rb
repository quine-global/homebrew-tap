class QforgeRed < Formula
  desc "CLI tool for interacting with Forgejo (quine-global fork, built from the forge)"
  homepage "https://forge.in.quineglobal.com/quine-global/forgejo-cli"
  url "ssh://git@forge.in.quineglobal.com:2200/quine-global/forgejo-cli.git",
      branch:   "quine",
      revision: "ae53200393e334c4fac8348a82a9708c4989ecac"
  version "0.8.0-dev-ae53200"
  license any_of: ["Apache-2.0", "MIT"]
  head "ssh://git@forge.in.quineglobal.com:2200/quine-global/forgejo-cli.git", branch: "quine"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "openssl@4"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  conflicts_with "forgejo-cli", because: "both install `fj`"

  def install
    system "cargo", "install", *std_cargo_args

    generate_completions_from_executable(bin/"fj", "completion")
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/fj version")
  end
end
