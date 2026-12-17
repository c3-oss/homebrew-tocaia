# Tocaia for Homebrew

Install [Tocaia](https://github.com/c3-oss/tocaia) on an Apple Silicon
Mac running macOS Tahoe 26 or later.

```sh
brew tap c3-oss/tocaia
brew trust --cask c3-oss/tocaia/tocaia
brew install --cask c3-oss/tocaia/tocaia
```

Open Tocaia from Applications. Follow the [first meeting guide](https://github.com/c3-oss/tocaia#your-first-meeting)
to grant audio permissions and configure transcription.

To update, run `brew upgrade --cask tocaia`. To remove the app, run
`brew uninstall --cask tocaia`. Your meeting history and settings stay
on your Mac.

## Releases

The [update workflow](.github/workflows/update.yml) checks the latest
stable Tocaia release hourly and on demand. It verifies the disk image
against the published SHA-256 file and GitHub's release asset digest
before committing a new cask version.
