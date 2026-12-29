# homebrew-tap

Homebrew tap for Quine apps. Public, read-only at
[git.quineglobal.com/quine-global/homebrew-tap](https://git.quineglobal.com/quine-global/homebrew-tap.git)
(the canonical repo is on the forge, which is tailnet-only), mirrored to [github.com/quine-global/homebrew-tap](https://github.com/quine-global/homebrew-tap).

```sh
brew tap quine/tap https://git.quineglobal.com/quine-global/homebrew-tap.git
brew trust quine/tap
brew install --cask quintodrome
brew install --cask quine-hyper
brew install --cask pippin
brew install --cask homebrew-explorer
```

| Cask | App | Source |
|------|-----|--------|
| `quintodrome` | Quintodrome (Navidrome desktop app) | [git.quineglobal.com](https://git.quineglobal.com/quine-global/quintodrome.git) |
| `quine-hyper` | Hyper terminal, Quine fork | [GitHub](https://github.com/quine-global/hyper) |
| `pippin` | Client for macOS High Performance Screen Sharing, Quine fork | [git.quineglobal.com](https://git.quineglobal.com/quine-global/pippin.git) |
| `homebrew-explorer` | Homebrew Explorer (desktop app for Homebrew) | [git.quineglobal.com](https://git.quineglobal.com/quine-global/homebrew-explorer.git) |

`quine-hyper` works on macOS and on Homebrew on Linux (x86_64 and arm64, as an
AppImage). On macOS it installs `Hyper.app` and the `hyper` command, like the
official `hyper` cask, so only one of the two can be installed there.
`quintodrome` and `homebrew-explorer` are macOS only, and `pippin` is macOS on Apple silicon only.

The URL is required: without one, `brew tap` assumes a GitHub repo. Homebrew
refuses to load casks from a tap you haven't trusted, hence `brew trust`.

If you tapped it from the old address (`forge.quinefoundation.com`), point it
at the new one:

```sh
brew tap --custom-remote quine/tap https://git.quineglobal.com/quine-global/homebrew-tap.git
```

If you tapped it under an older name, switch over:

```sh
brew untap quine/quintodrome   # or quine-global/tap
brew tap quine/tap https://git.quineglobal.com/quine-global/homebrew-tap.git
```

The casks are updated automatically by their app's release workflow:
[Quintodrome](https://git.quineglobal.com/quine-global/quintodrome.git),
[pippin](https://git.quineglobal.com/quine-global/pippin.git) and
[Homebrew Explorer](https://git.quineglobal.com/quine-global/homebrew-explorer.git) on Forgejo,
[Hyper](https://github.com/quine-global/hyper) on GitHub.
