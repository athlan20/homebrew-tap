cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.22"
  sha256 arm:   "7b9f749371cb221ca4567026b602eb16c31a26a297d1d621a9dcafa87f8871de",
         intel: "88501019273f3bfda4ce7976119a33c1233847e9061b35d6fb985f468ab26e63"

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
