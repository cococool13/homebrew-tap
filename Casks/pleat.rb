cask "pleat" do
  version "1.2.1"
  sha256 "2b6c6cc1801b07f66e357f4ac7697cc6218bf1b621e190ad21722cbf635dd8af"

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
