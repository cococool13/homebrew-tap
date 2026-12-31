cask "spiral-wallpaper" do
  version "3.2.0"
  sha256 "0c2ff9bd0498869cd22b86d991b3fcbb1335f2b206df4a89dbdd0e71ec40f0aa"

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
