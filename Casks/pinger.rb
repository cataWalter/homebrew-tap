cask "pinger" do
  version "0.61"
  sha256 "cfac0c70388d93e57436cc4b67c8842656dbbb6c76a9ba6d5116463475613393"

  url "https://github.com/cataWalter/pinger/releases/download/v0.61/Pinger-0.61-macos-universal.dmg"
  name "Pinger"
  desc "Triage-focused Matrix desktop client with local AI assistance"
  homepage "https://github.com/cataWalter/pinger"

  depends_on macos: :ventura

  app "Pinger.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{appdir}}/Pinger.app"]
  end

  zap trash: [
    "~/Library/Application Support/gomuks-desktop",
    "~/Library/Caches/gomuks-desktop",
  ]
end
