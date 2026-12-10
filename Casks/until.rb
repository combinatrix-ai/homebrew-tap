cask "until" do
  version "1.3.1"
  sha256 "c3dfcad6eda22b1de1b4a554b3b1cf384273f89b0cdddd369e505f9b2150d311"

  url "https://github.com/combinatrix-ai/until/releases/download/v#{version}/Until-v#{version}.dmg"
  name "Until"
  desc "Next meeting countdown, day timeline, and meeting notes in the menu bar"
  homepage "https://until.combinatrix.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Until.app"

  zap trash: [
    "~/Library/Application Support/Until",
    "~/Library/Caches/ai.combinatrix.until",
    "~/Library/Group Containers/3Y275A5TZ8.ai.combinatrix.until",
    "~/Library/HTTPStorages/ai.combinatrix.until",
    "~/Library/Preferences/ai.combinatrix.until.plist",
  ]
end
