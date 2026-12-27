# homebrew-github-client

Homebrew tap for [GitHub-клиент](https://github.com/alexorlovss47-jpg/github-client) —
a native GitHub client for macOS that shows your repositories, pull requests and
issues without opening a browser.

## Install

```bash
brew install --cask alexorlovss47-jpg/github-client/github-client
```

One command: it taps this repository, downloads the DMG, and puts the app in
`/Applications`.

If Homebrew asks you to trust the tap, accept it or run:

```bash
brew trust alexorlovss47-jpg/github-client
```

## Upgrade

```bash
brew update
brew upgrade --cask github-client
```

## Uninstall

```bash
brew uninstall --cask github-client
```

To remove preferences and application data as well:

```bash
brew uninstall --zap --cask github-client
```

## Note on code signing

The app is ad-hoc signed and **not notarized** by Apple (notarization requires
a paid Apple Developer account). Installing through Homebrew avoids the
Gatekeeper prompt, because Homebrew clears the quarantine flag as part of a
cask install.

If you install the DMG by hand instead, macOS may refuse to open it. In that
case right-click → **Open** → **Open**, or run:

```bash
xattr -dr com.apple.quarantine /Applications/github-client.app
```

## Requirements

- macOS 11 Big Sur or later
- Apple Silicon (arm64) build

## Authorization

The app reads your GitHub token from `GITHUB_TOKEN`, or falls back to
`gh auth token`. With no token, only public requests work.

## Updating this tap

When a new release is published, update `version` and `sha256` in
`Casks/github-client.rb`:

```bash
VERSION=<new version>
curl -sL -o gh.dmg \
  "https://github.com/alexorlovss47-jpg/github-client/releases/download/v${VERSION}/github-client_${VERSION}_aarch64.dmg"
shasum -a 256 gh.dmg
```

Then commit and push. Homebrew picks it up on the user's next `brew update`.

## License

The cask definition is MIT, same as the application.
