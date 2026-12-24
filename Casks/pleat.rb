cask "pleat" do
  version "1.2.0"
  sha256 "3c37c4961e4d58c40576f3b042e1dcca8807de51a30e2f151c4db11357dd9af3"

  url "https://github.com/cococool13/pleat/releases/download/v#{version}/Pleat.zip"
  name "Pleat"
  desc "Fast ZIP app"
  homepage "https://pleat.cohencool.workers.dev/"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Pleat.app"
  binary "#{appdir}/Pleat.app/Contents/Helpers/pleat"

  zap trash: "~/Library/Preferences/com.cohen.pleat.plist"
end
