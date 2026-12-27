cask "scrollio" do
  version "1.3.1"
  sha256 "91841b0d00cdeba4e72e39ec1339a71bd6fa4a7078eaa95c28ad36e373a32427"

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
