cask "scrollio" do
  version "1.4.3"
  sha256 "5b139046ead96306bbfa48ce08255656d97a0ab90364733f53c624f7d9210892"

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
