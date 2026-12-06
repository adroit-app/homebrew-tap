# adroit-app/homebrew-tap

The Homebrew tap of [Adroit](https://github.com/adroit-app/Adroit) and the
programs around it.

| Install | What it is | File |
| --- | --- | --- |
| `brew install --cask adroit-app/tap/adroit` | [Adroit](https://github.com/adroit-app/Adroit), Apple silicon | `Casks/adroit.rb` |
| `brew install --cask adroit-app/tap/adroit-chat` | [Adroit Chat](https://github.com/adroit-app/adroit-chat), a chat window for a coding agent, and its `adroit-chat` command; Apple silicon | `Casks/adroit-chat.rb` |
| `brew install adroit-app/tap/acp-adapter` | [acp-adapter](https://github.com/adroit-app/acp-adapter), the `acp-adapter` command; macOS on Apple silicon, Linux on x86_64 and aarch64 | `Formula/acp-adapter.rb` |

Each release updates its cask or formula through `.github/workflows/update.yml`,
which the release workflow dispatches to, naming the file to move. A dispatch
that names no file moves `Casks/adroit.rb`: a release of Adroit, or of
Adroit Desktop (adroit-app/adroit-desktop-client), which also moves the cask
to its own disk image and points `adroit` at the CLI the app carries.
