# homebrew-tap

Homebrew tap for [Pugi](https://pugi.io): an AI product team in your terminal.

## Install Pugi CLI

```bash
brew install pugi-io/tap/pugi
pugi --version        # Pugi 2.0.0-beta.7
pugi login
```

The formula installs Pugi CLI 2 (the published `@pugi/cli` npm package, npm `latest`) with Homebrew's `node`.
Pugi downloads its engine on the first run (about 90 MB, once). Update with `brew upgrade pugi`: Pugi's own
background update is off in a Homebrew install.

Pugi CLI 1.x is no longer in this tap. To stay on it: `npm i -g @pugi/cli@legacy`.

## Updating the formula

Bump `Formula/pugi.rb` when a `@pugi/cli` release moves npm `latest`: the version in `url` and `version`, and the
`sha256` of that tarball:

```bash
curl -sL https://registry.npmjs.org/@pugi/cli/-/cli-<version>.tgz | shasum -a 256
brew style Formula/pugi.rb
```
