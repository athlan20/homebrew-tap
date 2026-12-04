cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.14"
  sha256 arm:   "40919128079c3b4784d9ea06fb6290478d10377ff268ea18145d066a05bd6d27",
         intel: "955430a95a23053137f392dddc7fcaf8c9c0e40860ba48cc667768ef46e1bbed"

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
