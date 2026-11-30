# adroit-app/homebrew-tap

The Homebrew tap of [Adroit](https://github.com/adroit-app/Adroit).

```sh
brew install --cask adroit-app/tap/adroit
```

Each release of Adroit updates `Casks/adroit.rb` through `.github/workflows/update.yml`.
A release of Adroit Desktop (adroit-app/adroit-desktop-client) also moves the
cask to its own disk image, and points `adroit` at the CLI the app carries.
