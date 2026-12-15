cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.21"
  sha256 arm:   "cd9016c76e5d05287206e014c0ffeb7bb14da1c4bdc39119716634070af92c04",
         intel: "2a641829489ea24092b8f4a75aa44a49ee62fada951f80acb32e8e3dcb29d0f0"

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
