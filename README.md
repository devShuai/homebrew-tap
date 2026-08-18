# Homebrew Tap for Specus

This tap distributes the macOS Specus command-line client for Apple Silicon and Intel Macs.

## Install

```bash
brew install --cask devshuai/specus/specus-client
```

Specus Client requires a JSONC configuration file:

```bash
specus-client -config /path/to/client.jsonc
```

## Upgrade

```bash
brew update
brew upgrade --cask specus-client
```

## Uninstall

```bash
brew uninstall --cask specus-client
```

## License

This tap is available under the [MIT License](LICENSE). Specus releases are provided by the
[Specus repository](https://github.com/devShuai/specus).
