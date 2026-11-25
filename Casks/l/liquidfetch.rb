cask "liquidfetch" do
  version "1.1"
  sha256 "a806ed09f124fc4ea85b64ccb47522355edaf9a028cc41a1400f78d3f422c1cb"

  url "https://www.apptorium.com/public/products/liquidfetch/releases/LiquidFetch-#{version}.zip"
  name "LiquidFetch"
  desc "Visual system information viewer for creating polished system summaries"
  homepage "https://www.apptorium.com/liquidfetch"

  livecheck do
    url "https://www.apptorium.com/updates/liquidfetch"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "LiquidFetch.app"

  uninstall quit: "com.apptorium.LiquidFetch-Direct"

  zap trash: [
    "~/Library/HTTPStorages/com.apptorium.LiquidFetch-Direct",
    "~/Library/Preferences/com.apptorium.LiquidFetch-Direct.plist",
    "~/Library/WebKit/com.apptorium.LiquidFetch-Direct",
  ]
end
