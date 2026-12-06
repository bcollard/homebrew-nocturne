cask "nocturne" do
  version "1.0.0"
  sha256 "ecca1976196ca9c71f95633304175a9ed17b2d2ea80a1273f5c376b70e6d9f2e"

  url "https://github.com/bcollard/nocturne/releases/download/v#{version}/Nocturne-#{version}.zip"
  name "Nocturne"
  desc "Open-source menu bar app that keeps your Mac awake"
  homepage "https://nocturne.runlocal.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Nocturne.app"

  uninstall launchctl: "io.github.bcollard.Nocturne.helper"

  zap trash: [
    "~/Library/Containers/io.github.bcollard.Nocturne",
    "~/Library/Preferences/io.github.bcollard.Nocturne.plist",
  ]
end
