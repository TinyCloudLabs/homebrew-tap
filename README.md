# TinyCloud Homebrew Tap

Homebrew formulae for [TinyCloud](https://tinycloud.xyz).

## Install

The TinyCloud CLI, with the TinyCloud node:

```sh
brew install tinycloudlabs/tap/tinycloud
tinycloud setup
```

`tinycloud setup` starts a personal node on your computer and points the CLI at it.

The node on its own, for servers that do not need the CLI:

```sh
brew install tinycloudlabs/tap/tinycloud-node
```

## Formulae

| Formula | Installs |
|---------|----------|
| `tinycloud` | The `tinycloud` CLI (`@tinycloud/cli`) and the `tinycloud-node` server |
| `tinycloud-node` | The `tinycloud-node` server |

## Upgrade

```sh
brew upgrade tinycloudlabs/tap/tinycloud
```
