# frozen_string_literal: true

cask "ember" do
  version :latest
  sha256 :no_check

  url "https://ember.cohencool.workers.dev/downloads/Ember.dmg"
  name "Ember"
  desc "Warms and dims the display after sunset"
  homepage "https://ember.cohencool.workers.dev/"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Ember.app"

  zap trash: "~/Library/Preferences/com.cohen.ember.plist"
end
