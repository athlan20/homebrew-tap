cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "240ca3b115a589da0f40562d86b9ff77d7b5e19180db6bf7d3d90df97e9d491e",
         intel: "1a827ec1575c64583acaa4aa7006f6aa7f57dd55cac7338b3d983408fe1040ee"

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
