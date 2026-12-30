# Template for the Matty cask in the karyalabs/tap Homebrew tap (repository karyalabs/homebrew-tap, #203, #2214).
# scripts/homebrew-cask fills in the version and the DMG's SHA-256 from a release's
# SHA256SUMS; the release workflow opens the bump pull request on the tap.
cask "matty" do
  version "1.7.0"
  sha256 "a81478d71162258a6cf6ca84e35993e34b537cb4e1fc7b43c2b51fc92c7a50ec"

  url "https://github.com/karyalabs/matty/releases/download/v#{version}/Matty-#{version}.dmg"
  name "Matty"
  desc "Unofficial native desktop client for Mattermost"
  homepage "https://karyalabs.dev/matty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The in-app updater is the one update path (PLAN §10), so brew leaves an
  # installed copy alone unless asked with --greedy.
  auto_updates true
  depends_on macos: :ventura

  app "Matty.app"

  zap trash: [
    "~/Library/Application Support/Matty",
    "~/Library/Caches/Matty",
    "~/Library/Logs/Matty",
    "~/Library/Preferences/dev.arya.matty.plist",
    "~/Library/Saved Application State/dev.arya.matty.savedState",
  ]
end
