cask "kliploft" do
  version "2.69"
  sha256 "bef50db0b4f4f08ac3f4c4b5989a12c65d793f789a694078ee6a06cf3b125b39"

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
