cask "scrollio" do
  version "1.4.2"
  sha256 "3654cae2dbda7db63da029f6c89d56c51b440841aeed4138e397f20a146c660b"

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
