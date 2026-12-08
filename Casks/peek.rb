cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.18"
  sha256 arm:   "4719338d5812268b6cbe0b2c5831f1b6c3530ebb0dcd405e1012be674057c96d",
         intel: "2c95b993158493ae9c80b7eba6e10aaa9b3976ccb76c8120a340dc84ec94ad31"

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
