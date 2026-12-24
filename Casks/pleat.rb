cask "pleat" do
  version "1.0.0"
  sha256 "27ca623c48f05d423a528b2c40571f1fed19e127b2fce17fe711086d392aa1ba"

  url "https://github.com/cococool13/pleat/releases/download/v#{version}/Pleat.zip"
  name "Pleat"
  desc "Fast ZIP app"
  homepage "https://pleat.cohencool.workers.dev/"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Pleat.app"

  zap trash: "~/Library/Preferences/com.cohen.pleat.plist"
end
