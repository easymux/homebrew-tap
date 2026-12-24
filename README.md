# homebrew-tap

Homebrew tap for easymux, multiplexing for coding agents.

The app, macOS:

```sh
brew tap easymux/tap && brew trust easymux/tap && brew install --cask easymux && xattr -dr com.apple.quarantine /Applications/easymux.app
```

The cask also links the `easymux` command line. On Linux, the command line alone:

```sh
brew install easymux/tap/easymux
```

`brew trust` is required for any third-party tap. The `xattr` step is required
because easymux is not notarized by Apple: without it macOS blocks the app on
first launch. Homebrew's `--no-quarantine` option no longer exists as of
Homebrew 6.

If you installed the app as the `emux` cask before, switch once:
`brew uninstall --cask emux && brew install --cask easymux`.
