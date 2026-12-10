# Homebrew Tap

This is a [Homebrew](https://brew.sh/) tap for tools by [@yeasy](https://github.com/yeasy).

## Setup

```bash
brew tap yeasy/tap
```

## Available Packages

### CLIs

| Package | Type | Description | Install |
|---------|------|-------------|---------|
| [mdpress-cli](https://github.com/yeasy/mdpress) | Cask | Publish Markdown as site, PDF, HTML, ePub | `brew install --cask yeasy/tap/mdpress-cli` |
| [ask](https://github.com/yeasy/ask) | Cask | Agent Skills Kit — package manager for AI agent skills | `brew install --cask yeasy/tap/ask` |
| [autoppt](https://github.com/yeasy/autoppt) | Formula | Generate professional presentations using AI | `brew install yeasy/tap/autoppt` |

### Desktop Apps (macOS)

| Package | Type | Description | Install |
|---------|------|-------------|---------|
| [mdpress-desktop](https://github.com/yeasy/mdpress) | Cask | Read and publish Markdown books in the native Mac app | `brew install --cask yeasy/tap/mdpress-desktop` |
| [ask-desktop](https://github.com/yeasy/ask) | Cask | ASK Desktop App — visual skill manager | `brew install --cask yeasy/tap/ask-desktop` |

## Update

```bash
brew update
brew upgrade <package>           # formulae
brew upgrade --cask <package>    # casks
```

## Migrating `ask` from the old formula

`ask` used to be a formula; it is now a cask (the formula stopped at 1.9.9). `brew update` migrates it automatically when possible. Otherwise run:

```bash
brew uninstall --formula ask
brew install --cask yeasy/tap/ask
```

## Uninstall

```bash
brew uninstall <package>         # formulae
brew uninstall --cask <package>  # casks
brew untap yeasy/tap
```
