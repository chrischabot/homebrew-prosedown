cask "prosedown" do
  version "0.1.0"
  sha256 "70051b4b040084ab8f3f7ef98d10e90a1acfa6ed348245c5bd8e07b31c68f836"

  url "https://github.com/chrischabot/ProseDown/releases/download/v#{version}/ProseDown.dmg"
  name "ProseDown"
  desc "Fast native markdown viewer for macOS"
  homepage "https://github.com/chrischabot/ProseDown"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "ProseDown.app"

  zap trash: [
    "~/Library/Application Support/ProseDown",
    "~/Library/Caches/app.prosedown",
    "~/Library/Preferences/app.prosedown.plist",
    "~/Library/Saved Application State/app.prosedown.savedState",
  ]
end
