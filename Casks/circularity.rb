cask "circularity" do
  version "0.6.1"
  sha256 "4e3ecc4a2e44ea337a8835424e9f958f59a5987ad65cd2010bd067403f607282"

  url "https://github.com/kunal12krishna/Circularity/releases/download/v#{version}/Circularity.dmg",
      verified: "github.com/kunal12krishna/Circularity/"
  name "Circularity"
  desc "File converter that opens as a wheel around the pointer while dragging"
  homepage "https://circularity.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Circularity.app"

  uninstall quit: "com.kunal.circularity"

  zap trash: [
    "~/Library/Application Support/Circularity",
    "~/Library/Preferences/com.kunal.circularity.plist",
  ]

  caveats <<~EOS
    macOS will show a warning, because Circularity isn't notarized by Apple yet.
    Homebrew doesn't change that, and the warning comes back after an upgrade.

      1. Open Circularity. When macOS warns you, click Done, not Move to Trash.
      2. Open System Settings > Privacy & Security and scroll down.
      3. Click Open Anyway. macOS asks you to confirm, then Circularity opens.

    On macOS 13 or 14: right-click Circularity in Applications, choose Open,
    then Open again.
  EOS
end
