# Homebrew Tap for Specus

This tap distributes the macOS Specus command-line client for Apple Silicon and Intel Macs.

## Install

```bash
brew install --cask devshuai/specus/specus-client
```

Open the local browser workspace (v1.2.6 or later). A missing configuration can be created there:

```bash
specus-client ui --config /path/to/client.jsonc
```

The workspace listens only on `127.0.0.1` and uses a one-time code from the terminal.
Saving configuration does not connect automatically. Closing the browser keeps the
tunnel running; Ctrl+C in the management terminal disconnects its owned tunnel and exits.
For manual browser access use `--no-open`; `--port 8765` selects a fixed loopback port.
For pure CLI operation use `specus-client --config /path/to/client.jsonc`.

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
