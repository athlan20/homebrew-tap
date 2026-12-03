cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.12"
  sha256 arm:   "a8a399808f2014add92a66745e10c67505875edf3e3712138225b9ce48a3c5fc",
         intel: "f69ddf3ee301c71a6b131f63aed6b5ffd899eb40928615d8e76628ffd7b8939d"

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
