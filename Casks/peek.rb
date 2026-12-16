cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.23"
  sha256 arm:   "62cb2a7e2fe4844adcd3070b4715dd872255e08e492636a39fe36a9a605846da",
         intel: "1596ae50fa56ca93b893c861f816cc31a52cfbbfceb0aa76171ad7b4a7464d1c"

  url "https://github.com/athlan20/peek/releases/download/v#{version}/Peek-#{version}-#{arch}.dmg"
  name "Peek"
  desc "Sub-1MB native macOS menubar system monitor, disk analyzer, and app uninstaller"
  homepage "https://github.com/athlan20/peek"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Peek.app"

  zap trash: [
    "~/Library/Application Support/Peek",
    "~/Library/Preferences/cc.yuntianyou.peek.plist",
    "~/Library/Caches/cc.yuntianyou.peek",
  ]
end
