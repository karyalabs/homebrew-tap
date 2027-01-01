# Template for the Matty cask in the karyalabs/tap Homebrew tap (repository karyalabs/homebrew-tap, #203, #2214).
# scripts/homebrew-cask fills in the version and the DMG's SHA-256 from a release's
# SHA256SUMS; the release workflow opens the bump pull request on the tap.
cask "matty" do
  version "1.8.1"
  sha256 "777dd137c72612782b6c16a04713b55bdd3fd7165738b409462f97360bae425b"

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
