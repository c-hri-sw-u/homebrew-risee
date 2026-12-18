cask "risee" do
  version "1.0.5"
  sha256 "d1d79c43992797be8d5a455878b6e7541b5631d2d48b7b902c689cb42bede862"

  url "https://github.com/c-hri-sw-u/Risee/releases/download/v#{version}/Risee-#{version}.dmg"
  name "Risee"
  desc "Translate, polish and answer selected text from the menu bar"
  homepage "https://github.com/c-hri-sw-u/Risee"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Risee.app"

  zap trash: [
    "~/Library/Application Support/com.chriswu.risee",
    "~/Library/Caches/com.chriswu.risee",
    "~/Library/HTTPStorages/com.chriswu.risee",
    "~/Library/Preferences/com.chriswu.risee.plist",
  ]
end
