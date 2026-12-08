cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.19"
  sha256 arm:   "19ce83946fcf5e2f6441c8b14d76f6c6e02a1f63b0cf2ded099739a81bc8df7c",
         intel: "f32aab49482ce9e796921a0d9a1e5934a8152162d435df4cc9433aed0815a6e6"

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
