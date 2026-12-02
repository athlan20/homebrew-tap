cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.8"
  sha256 arm:   "4f0f3442279a1619b3b1c4af0afe55d7f3ef06b259a97c1d027847ca8269ede4",
         intel: "4585932c37908f283193f1fb97356eedeefe3901dbd55c2ff74c9887c72c36b4"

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
