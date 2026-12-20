# Homebrew tap for Link

[Link](https://github.com/novnski/link) is a local gateway for apps, tools and agents. Its command is `mlink`.

## Install

The formula is added by the first stable [Link release](https://github.com/novnski/link/releases). Until it appears in this repository, use the [source build](https://github.com/novnski/link#install--build).

```sh
brew install novnski/tap/link
mlink --version
```

## Upgrade

```sh
brew update
brew upgrade novnski/tap/link
```

If you run the background service, restart it after upgrading. For the transition from the older `link` command, see the [upgrade guide](https://github.com/novnski/link/blob/main/docs/operations.md#upgrade-the-cli).

The [release workflow](https://github.com/novnski/link/actions/workflows/release.yml) updates `Formula/link.rb` from verified stable release archives. Prereleases leave the tap unchanged.
