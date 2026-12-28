# frozen_string_literal: true

cask "berth" do
  version :latest
  sha256 :no_check

  url "https://berth.cohencool.com/downloads/Berth.dmg"
  name "Berth"
  desc "Dock replacement with widgets and a dock for each part of the day"
  homepage "https://berth.cohencool.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Berth.app"

  zap trash: "~/Library/Preferences/com.cohen.berth.plist"
end
