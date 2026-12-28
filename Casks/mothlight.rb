# frozen_string_literal: true

cask "mothlight" do
  version :latest
  sha256 :no_check

  url "https://mothlight.cohencool.workers.dev/Mothlight.dmg"
  name "Mothlight"
  desc "Fast native player for Apple Music"
  homepage "https://mothlight.cohencool.workers.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mothlight.app"

  zap trash: "~/Library/Preferences/com.cohen.mothlight.plist"
end
