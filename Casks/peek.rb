cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.15"
  sha256 arm:   "06631f9158b63773bdc118c8ff3dad2a80d1e74766278eb0e32c54ac96f5472f",
         intel: "fa95c7f92fa7328a62741db886953af61d188aedc0dab2b22b40a2070b5ba897"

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
