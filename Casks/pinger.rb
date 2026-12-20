cask "pinger" do
  version "0.60"
  sha256 "c62efb6d625f50d388dd0e205beb0200a068bfb6736868692b2ce703e103d04b"

  url "https://github.com/cataWalter/pinger/releases/download/v0.60/Pinger-0.60-macos-universal.dmg"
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
