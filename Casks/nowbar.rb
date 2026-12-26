cask "nowbar" do
  version "1.9.0"
  sha256 "b5457cebdeb8c0939a2b3d9b7e0890e48df6038754b52248c997dc652a69858a"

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
