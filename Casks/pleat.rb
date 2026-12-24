cask "pleat" do
  version "1.1.0"
  sha256 "8de5aad4bf901c574d9ad76ba2da73a112f152731f2eda0c378a46d8c30e47b1"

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
