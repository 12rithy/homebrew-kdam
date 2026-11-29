# Kdam Keyboard for Mac

The Homebrew tap of [Kdam for Mac](https://12rithy.github.io/mac.html), a Khmer input method: Khmer on the NiDA layout and Khmer with Latin letters
(type knhom, pick ខ្ញុំ), with word suggestions under your text, in every app. Apple silicon, macOS 14 or later.

```bash
brew trust 12rithy/kdam
brew install --cask 12rithy/kdam/kdam
```

Then log out and log back in, and add **Kdam: Khmer** and **Kdam: Khmer (Latin)** in
System Settings ▸ Keyboard ▸ Input Sources ▸ Edit… ▸ + ▸ Khmer. macOS doesn't let an installer turn an input method on.

- Update: `brew upgrade --cask kdam`, then log out and in.
- Uninstall: `brew uninstall --cask kdam` (add `--zap` to delete what it learned and its settings too), and remove its
  input sources in System Settings.

Without Homebrew, download `Kdam-<version>.pkg` from the [releases](https://github.com/12rithy/homebrew-kdam/releases)
and open it.

Private by design: no network, no account, no ads; what it learns stays on your Mac.
[Privacy policy](https://12rithy.github.io/kdam-privacy/) · [Support](https://12rithy.github.io/kdam-privacy/support.html) ·
kdam.kb@proton.me

Kdam Keyboard is also on the [App Store](https://apps.apple.com/us/app/kdam-keyboard/id6834339050) and
[Google Play](https://play.google.com/store/apps/details?id=akshara.kdam.keyboard).
