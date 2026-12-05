cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.17"
  sha256 arm:   "9a620332605bc0b58aeb548b368218233c261c80dd41778cfac792d94374c9d5",
         intel: "0cdf45466fc5725e30bf548e3903b41daadb38c3858bbb71a53a9e5c77bb4c6f"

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
