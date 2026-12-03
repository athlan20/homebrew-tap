cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.13"
  sha256 arm:   "151048858a7af85d78b5d05bf00b5157564bb5559074516b8ec0ec17d5ac2d1d",
         intel: "7bdf5140e80136b26c370b0da873f2a2130d3fa6ced5e47185777c78b9089704"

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
