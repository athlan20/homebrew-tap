cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.16"
  sha256 arm:   "f242e3d553adaf57a93f311ff6e6d249315cfbd95f194fd43f398b6481a02097",
         intel: "ab92f7b9c8cc9410f4977459eacaed4e5fa75e47b50fde8a453886271551c571"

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
