cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.9"
  sha256 arm:   "1f53d0cde4af46cb37c82dd0377e0c59cb33ccd3b642d3e1b29637a5c05e96ad",
         intel: "8d635196ab97e6b9d958d88dffdda0138c561ea9e323192c0fd1f7fbf67c19d8"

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
