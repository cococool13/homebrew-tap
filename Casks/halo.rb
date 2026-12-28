# frozen_string_literal: true

cask "halo" do
  version :latest
  sha256 :no_check

  url "https://cohencool.com/halo/download/Halo.dmg"
  name "Halo"
  desc "Menu bar companion for one Tesla"
  homepage "https://cohencool.com/halo/"

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Halo.app"

  zap trash: "~/Library/Preferences/com.cohen.halo.plist"
end
