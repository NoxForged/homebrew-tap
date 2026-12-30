# Nox Forged Homebrew tap

```sh
brew tap noxforged/tap
brew trust noxforged/tap
brew install noxforged/tap/rustypad
```

Newer versions of Homebrew (checked with 7.0) load a tap that isn't Homebrew's own only after you add it and
say you trust it, which is what the first two lines do. If your Homebrew says `brew trust` is an unknown
command, leave that line out.

| Formula | What it is |
|---|---|
| `rustypad` | [RustyPad](https://github.com/NoxForged/rustypad): use an iPad as a second screen for your Mac over Wi-Fi. Built from source on your Mac. |

Building RustyPad needs an Apple silicon Mac with macOS Sequoia 15.6 or later and Xcode 26 or its Command Line
Tools. If you'd rather not build it, there is a ready-made download on RustyPad's
[releases page](https://github.com/NoxForged/rustypad/releases/latest).
