cask "spiral-wallpaper" do
  version "3.1.0"
  sha256 "dbcad58976b2798fee7f89ff102c015516def052258074a70d11ba7341ad617d"

  url "https://github.com/cococool13/spiral/releases/download/v#{version}/Spiral_#{version}_universal.dmg",
      verified: "github.com/cococool13/spiral/"
  name "Spiral"
  desc "Set wallpapers and typeset resumes in one app"
  homepage "https://spiralcc.tech/"

  # Needs 14.4; Homebrew only checks the major version.
  depends_on macos: :sonoma

  app "Spiral.app"

  # Everything the app writes lives under its bundle identifier.
  zap trash: [
    "~/Library/Application Support/app.spiral.wallpaper",
    "~/Library/Caches/app.spiral.wallpaper",
    "~/Library/Preferences/app.spiral.wallpaper.plist",
    "~/Library/Saved Application State/app.spiral.wallpaper.savedState",
    "~/Library/WebKit/app.spiral.wallpaper",
  ]
end
