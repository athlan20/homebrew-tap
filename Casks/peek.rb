cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.25"
  sha256 arm:   "bf378c959aa60a48aa1987fa11e781b62a7b6768178e075551cc4c0f99a2f6f1",
         intel: "3b3193de894eb15f3296292dd4cf15d44b3fd5393869e42b56d9a780b31a0b61"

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
