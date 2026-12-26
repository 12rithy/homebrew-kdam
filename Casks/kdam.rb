# Kdam's Homebrew cask, for the tap 12rithy/homebrew-kdam (docs/macos-plan.md, *Next*, 2): copied there as
# Casks/kdam.rb, with Kdam-<version>.pkg uploaded to that repo's release v<version>. Installed with
#
#     brew trust 12rithy/kdam          # Homebrew 7 loads casks from other taps only once they're trusted
#     brew install --cask 12rithy/kdam/kdam
#
# macos/package.sh --notarize writes the version and the package's checksum in here; nothing else changes per release.
# Homebrew runs the package's installer; turning Kdam on is left to the user, as macOS wants (the caveats say how).
cask "kdam" do
  version "1.8.1"
  sha256 "e4f0685a1a71d4e10ed1f1b87804a364b009eb112cdeb59a590fa7c1b3b8ab07"

  url "https://github.com/12rithy/homebrew-kdam/releases/download/v#{version}/Kdam-#{version}.pkg"
  name "Kdam Keyboard"
  desc "Khmer input method, with romanized Khmer"
  homepage "https://12rithy.github.io/mac.html"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  pkg "Kdam-#{version}.pkg"

  uninstall script:  {
              executable:   "/usr/bin/pkill",
              args:         ["-x", "Kdam"],
              must_succeed: false,
            },
            pkgutil: "akshara.kdam.inputmethod.Kdam.pkg",
            delete:  "/Library/Input Methods/Kdam.app"

  # What it learned and its settings (the privacy rules: all on this Mac).
  zap trash: [
    "~/Library/Application Support/akshara.kdam.inputmethod.Kdam",
    "~/Library/Preferences/akshara.kdam.inputmethod.Kdam.plist",
  ]

  caveats <<~EOS
    To start typing with Kdam, log out and log back in, then add Kdam: Khmer and Kdam: Khmer (Latin) in
      System Settings > Keyboard > Input Sources > Edit > + > Khmer
    macOS doesn't let an installer turn an input method on. After uninstalling, remove them there too.
  EOS
end
