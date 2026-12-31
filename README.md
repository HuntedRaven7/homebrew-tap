# homebrew-tap
My homebrew tap with apps that I need that doesn't normally ship.

## Usage

```sh
brew tap HuntedRaven7/tap
brew install voxtype
```

## Formulae

- `voxtype`: push-to-talk voice-to-text ([peteonrails/voxtype](https://github.com/peteonrails/voxtype)). Installs the prebuilt release binary for Linux (x86_64, aarch64) and macOS.

## Automation

- **Autobump:** `.github/workflows/autobump.yml` runs `brew bump --open-pr` daily and opens a PR when upstream releases a new version (via the formula's `livecheck` block). PRs opened with the default `GITHUB_TOKEN` don't trigger other workflows, so add a personal access token as the `HOMEBREW_TAP_TOKEN` secret if you want CI to run on bump PRs. Also enable "Allow GitHub Actions to create and approve pull requests" in the repo settings.
- **Tests:** `.github/workflows/tests.yml` runs `brew test-bot --only-tap-syntax` and builds and tests each formula a change adds or edits.
- **Dependencies:** `renovate.json` keeps GitHub Actions pinned and updated (needs the Renovate app installed).
