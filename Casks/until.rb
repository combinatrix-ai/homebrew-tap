cask "until" do
  version "1.3.0"
  sha256 "48a12b00e5a7d1661e0675be76d624b1ff095e2bd241a1fecada65c912497aec"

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
