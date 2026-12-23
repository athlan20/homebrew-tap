cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.24"
  sha256 arm:   "83885603dcf085d8bcf1c147ab72acb23838c80f4e56a9b134b85eef6d7b3f5e",
         intel: "2264fee84ee7094bef7aa43e2826ba6d1a3e22a8be4cc0a773bf918afdae52aa"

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
