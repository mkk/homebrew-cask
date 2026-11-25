cask "fivenotes" do
  version "3.3"
  sha256 "6a7b090ef088b44b0d1d3959fbb8f84103ae05a2bca9bb0dc2dac5492394fdae"

  url "https://www.apptorium.com/public/products/fivenotes/releases/FiveNotes-#{version}.zip"
  name "FiveNotes"
  desc "Menu bar note-taking app for five quick notes with Markdown and iCloud sync"
  homepage "https://www.apptorium.com/fivenotes"

  livecheck do
    url "https://www.apptorium.com/updates/fivenotes"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "FiveNotes.app"

  uninstall quit: "com.apptorium.FiveNotes3-paddle"

  zap trash: [
    "~/Library/Application Scripts/com.apptorium.FiveNotes3-paddle",
    "~/Library/Application Scripts/com.apptorium.FiveNotes3-paddle.ShareExtension",
    "~/Library/HTTPStorages/com.apptorium.FiveNotes3-paddle*",
    "~/Library/Preferences/com.apptorium.FiveNotes3-paddle.plist",
    "~/Library/WebKit/com.apptorium.FiveNotes3-paddle",
  ]
end
