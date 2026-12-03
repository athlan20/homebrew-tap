cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.11"
  sha256 arm:   "a426debb9a50292225fac170f56dad5d08ac5206428d785e2a384b590aeefe93",
         intel: "94b02267c2ad3c33415d0822bc8466cb3508d1eac41c4b2b7c2f3f5c528a1aa4"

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
