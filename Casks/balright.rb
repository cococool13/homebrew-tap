# frozen_string_literal: true

cask "balright" do
  version :latest
  sha256 :no_check

  url "https://balright.cohencool.workers.dev/downloads/Balright.dmg"
  name "Balright"
  desc "On-device dictation that types where you speak"
  homepage "https://balright.cohencool.workers.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Balright.app"

  zap trash: "~/Library/Preferences/com.cohen.balright.plist"
end
