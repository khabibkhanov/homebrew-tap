cask "nowbar" do
  version "1.8.0"
  sha256 "d65f6fe872d6fccfce48153e54c708497c8efd9f475d464335e907f0d210f3c5"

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
