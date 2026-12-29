cask "pinger" do
  version "0.65"
  sha256 "74853e190be2cb20231f69e2a882d25f314e1308bed4bc6d387d2be0ecee145a"

  url "https://github.com/cataWalter/pinger/releases/download/v0.65/Pinger-0.65-macos-universal.dmg"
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
