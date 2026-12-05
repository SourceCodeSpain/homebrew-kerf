# Homebrew tap for Kerf

[Kerf](https://kerfcss.dev) is a CSS framework that checks your design system and accessibility as you build. This tap installs the standalone `kerf`, which needs no Node, on macOS and Linux.

```sh
brew install sourcecodespain/kerf/kerf
kerf init
kerf build --live
```

`brew upgrade kerf` updates it. The formula follows [Kerf's releases](https://github.com/SourceCodeSpain/kerf/releases) on its own: a workflow checks for a new one every six hours and tests the install on macOS and Linux.

Other ways to install, including npm and Windows: [kerfcss.dev/docs/#install](https://kerfcss.dev/docs/#install).
