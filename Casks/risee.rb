cask "risee" do
  version "1.0.0"
  sha256 "90ecf663a8e64202c8ba09109484b06861012e1fa798cbb8eceef90b55344c3a"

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
