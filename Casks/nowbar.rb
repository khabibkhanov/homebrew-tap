cask "nowbar" do
  version "1.7.0"
  sha256 "179d4dd1a732036e55431dc259be178ea8c3bfdfd4351e28011b39ba71f88915"

  url "https://github.com/khabibkhanov/nowbar/releases/download/v#{version}/NowBar.dmg"
  name "NowBar"
  desc "Dynamic Island around the notch that shows what's playing"
  homepage "https://nowbar.renth.uz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "NowBar.app"

  uninstall quit: "uz.khabibkhanov.nowbar"

  zap trash: [
    "~/Library/Caches/uz.khabibkhanov.nowbar",
    "~/Library/HTTPStorages/uz.khabibkhanov.nowbar",
    "~/Library/Preferences/uz.khabibkhanov.nowbar.plist",
  ]
end
