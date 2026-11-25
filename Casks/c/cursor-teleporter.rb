cask "cursor-teleporter" do
  version "2.0"
  sha256 "ab371f3a59cd3cd9559c874046d1778a27bf6567c8637ce3d3dcaf3c85a74d3a"

  url "https://www.apptorium.com/public/products/cursor-teleporter/releases/CursorTeleporter-#{version}.zip"
  name "Cursor Teleporter"
  desc "Cursor movement utility for displays, saved points, and opposite screen edges"
  homepage "https://www.apptorium.com/cursor-teleporter"

  livecheck do
    url "https://www.apptorium.com/updates/cursor-teleporter"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Cursor Teleporter.app"

  uninstall quit: "com.apptorium.CursorTeleporter-Paddle"

  zap trash: [
    "~/Library/Application Scripts/com.apptorium.CursorTeleporter-Paddle",
    "~/Library/HTTPStorages/com.apptorium.CursorTeleporter-Paddle*",
    "~/Library/Preferences/com.apptorium.CursorTeleporter-Paddle.plist",
    "~/Library/WebKit/com.apptorium.CursorTeleporter-Paddle",
  ]
end
