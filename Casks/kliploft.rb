cask "kliploft" do
  version "2.68"
  sha256 "79a617686815aedfc3f8ef3b07f43f3a5c85be2cce136a8ff93798d2d67750a5"

  # Counts the install on kliploft.app, then redirects to /downloads/Klip-#{version}.dmg (see README)
  url "https://www.kliploft.app/brew/Klip-#{version}.dmg"
  name "KlipLoft"
  desc "Clipboard manager with pinboards, search and iCloud sync"
  homepage "https://www.kliploft.app/"

  livecheck do
    url "https://www.kliploft.app/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Klip.app"

  uninstall quit: "com.ronerez.Klip"

  zap trash: [
    "~/Library/Application Support/Klip",
    "~/Library/Caches/com.ronerez.Klip",
    "~/Library/HTTPStorages/com.ronerez.Klip",
    "~/Library/HTTPStorages/com.ronerez.Klip.binarycookies",
    "~/Library/Preferences/com.ronerez.Klip.plist",
  ]
end
