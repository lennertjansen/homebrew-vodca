cask "vodca" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "cb28cc8ab138bfe85a6e06dd0a43d54f2b25a91006f39a50fe5d124fb58c9568",
         intel: "979ccb245c162b5c502ff7010b3fa87afe838e14c991a781b648a1f1951dc14d"

  url "https://github.com/lennertjansen/vodca/releases/download/v#{version}/VoDCA-#{version}-#{arch}.zip"
  name "VoDCA"
  desc "Reads coding agent replies aloud and speaks selected text"
  homepage "https://github.com/lennertjansen/vodca"

  depends_on macos: :sonoma

  app "VoDCA.app"
  binary "#{appdir}/VoDCA.app/Contents/MacOS/vodca"

  # Homebrew runs uninstall steps on upgrade too, so the cask removes nothing itself: hooks and
  # launch agents point at the stable vodca path and survive an upgrade. It starts nothing either:
  # the daemon and the app notice their executable was replaced and restart once idle.

  zap trash: [
    "~/.config/vodca",
    "~/Library/Application Support/vodca",
    "~/Library/Caches/vodca",
    "~/Library/Logs/vodca",
  ]

  caveats <<~EOS
    Run this once to store your ElevenLabs key, start VoDCA at login and hook up your agents:
      vodca setup

    To remove VoDCA for good, take its hooks out of your agents first, then the app:
      vodca uninstall
      brew uninstall --cask vodca
  EOS
end
