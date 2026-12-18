cask "risee" do
  version "1.0.6"
  sha256 "b7f7a9b05b9c371ba24e4254fbe8e8e39756ef3b210856ce5c69dbd7d1cd7da6"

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
