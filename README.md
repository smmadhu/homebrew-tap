# smmadhu/homebrew-tap

Homebrew casks for macOS apps by [smmadhu](https://github.com/smmadhu). Every app here is
signed with a Developer ID and notarized by Apple.

## Set up the tap (once)

```sh
brew tap smmadhu/tap
brew trust --tap smmadhu/tap
```

`brew trust` is needed once: Homebrew only loads casks from third-party taps after you trust
them. Trusting the tap covers every app in it, including ones added later.

## Apps

### FocusPad

A floating focus panel for macOS: one Task, its notes, and a Timer or Stopwatch.
[Project page](https://github.com/smmadhu/FocusPad)

```sh
brew install --cask smmadhu/tap/focuspad
```

### SimpleShot

Fast, private screenshots and screen recordings: annotate, blur, copy text (OCR), record video
or GIFs, and scrolling screenshots. [Project page](https://github.com/smmadhu/simpleshot)

```sh
brew install --cask smmadhu/tap/simpleshot
```

## Update and uninstall

- Update: `brew upgrade --cask <app>`
- Uninstall: `brew uninstall --cask <app>` (add `--zap` to also delete the app's data)
