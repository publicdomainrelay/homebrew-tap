# publicdomainrelay/tap

The Homebrew tap of [socialweb.computer](https://socialweb.computer/): macOS on Apple Silicon, Linux on x86_64 and arm64.

```sh
brew install publicdomainrelay/tap/socialweb-computer     # install
brew update && brew upgrade socialweb-computer            # upgrade
brew uninstall socialweb-computer                         # uninstall; its state directory is kept
brew untap publicdomainrelay/tap                          # remove the tap too
```

The Mac app, to rent out this Mac's CPU and memory (Apple Silicon, macOS 15 or later):

```sh
brew install --cask publicdomainrelay/tap/socialweb-computer-provider
```

CI writes `Formula/socialweb-computer.rb` after each stable release
(`scripts/homebrew-publish.sh` of the socialweb-computer-kcp repository): do not edit it here.
