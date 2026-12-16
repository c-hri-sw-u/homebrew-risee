cask "risee" do
  version "1.0.2"
  sha256 "99cbdf458d2561de282962d44a998d0f4dc957874ea9200111703a80031106de"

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
