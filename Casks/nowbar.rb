cask "nowbar" do
  version "1.6.0"
  sha256 "085e6bba2edbf038f57175130bf8ff9d30de504f3b9facf5f8cd8a282977cabb"

  url "https://github.com/khabibkhanov/nowbar/releases/download/v#{version}/NowBar.dmg"
  name "NowBar"
  desc "Dynamic Island for the Mac notch that shows what's playing"
  homepage "https://nowbar.renth.uz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "NowBar.app"

  uninstall quit: "uz.khabibkhanov.nowbar"

  zap trash: [
    "~/Library/Caches/uz.khabibkhanov.nowbar",
    "~/Library/HTTPStorages/uz.khabibkhanov.nowbar",
    "~/Library/Preferences/uz.khabibkhanov.nowbar.plist",
  ]
end
