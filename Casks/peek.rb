cask "peek" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.20"
  sha256 arm:   "6da910d15202a0d705c43880ade6f2f7fec9c9bad51b354b668d7ae7f121c52c",
         intel: "f14e0f76c52c871138a82dfc0976f8c729a24d39e16ac9a92e57cdcd298f9d18"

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
