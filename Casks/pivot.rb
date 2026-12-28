# frozen_string_literal: true

cask "pivot" do
  version :latest
  sha256 :no_check

  url "https://pivot-5sx.pages.dev/download/Pivot.dmg"
  name "Pivot"
  desc "Finds a daily mix from the chords, key and tempo of songs you replay"
  homepage "https://pivot-5sx.pages.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Pivot.app"

  zap trash: "~/Library/Preferences/com.cohen.pivot.plist"
end
