cask "circularity" do
  version "0.5.2"
  sha256 "26f3c37a624228fbeb2bd586f1e823a872203260ae037567d6abff31bc052602"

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
    Circularity isn't notarised by Apple yet, so macOS asks once:

      macOS 15 and later: open it once and click Done, then go to
        System Settings > Privacy & Security > Open Anyway
      macOS 13 and 14: right-click it in Applications and choose Open
  EOS
end
