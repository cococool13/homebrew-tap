# frozen_string_literal: true

cask "unboxed" do
  version :latest
  sha256 :no_check

  url "https://unboxed.cohencool.workers.dev/download/Unboxed.dmg"
  name "Unboxed"
  desc "Cleans, uninstalls and tunes the system"
  homepage "https://unboxed.cohencool.workers.dev/"

  depends_on macos: ">= :sonoma"

  app "Unboxed.app"

  zap trash: "~/Library/Preferences/com.cohen.unboxed.plist"
end
