cask "until" do
  version "1.2.0"
  sha256 "77a0434c73592eb0361cf4a7d263bba30258336f79109807265777facae57d99"

  url "https://github.com/combinatrix-ai/until/releases/download/v#{version}/Until-v#{version}.dmg"
  name "Until"
  desc "Next meeting countdown, day timeline, and meeting notes in the menu bar"
  homepage "https://until.combinatrix.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Until.app"

  zap trash: [
    "~/Library/Application Support/Until",
    "~/Library/Caches/ai.combinatrix.until",
    "~/Library/Group Containers/3Y275A5TZ8.ai.combinatrix.until",
    "~/Library/HTTPStorages/ai.combinatrix.until",
    "~/Library/Preferences/ai.combinatrix.until.plist",
  ]
end
