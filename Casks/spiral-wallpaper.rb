cask "spiral-wallpaper" do
  version "3.0.0"
  sha256 "e6a778650eb8bbb2cd85b5ab10a5589ce63b9fad775c6cf9c13e610a0c52d388"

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
