cask "scrollio" do
  version "1.4.1"
  sha256 "74e655b80ca3ba7c8488578de47ac627cd82607d6522eca03622d1a43dd9a69c"

  url "https://github.com/Scorpio3310/scrollio/releases/download/v#{version}/Scrollio-#{version}.dmg"
  name "Scrollio"
  desc "Smooth scrolling and shortcuts for any mouse"
  homepage "https://scrollio.klemenc.dev/"

  livecheck do
    url "https://github.com/Scorpio3310/scrollio/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Scrollio.app"

  uninstall quit:       "com.nikklemenc.Scrollio",
            login_item: "Scrollio"

  zap trash: [
    "~/Library/Application Support/com.nikklemenc.Scrollio",
    "~/Library/Caches/com.nikklemenc.Scrollio",
    "~/Library/HTTPStorages/com.nikklemenc.Scrollio",
    "~/Library/HTTPStorages/com.nikklemenc.Scrollio.binarycookies",
    "~/Library/Preferences/com.nikklemenc.Scrollio.plist",
    "~/Library/Preferences/com.nikklemenc.Scrollio.toast.plist",
  ]
end
