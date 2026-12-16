cask "pinger" do
  version "0.54"
  sha256 "62a0960ccd09d255e8d745a81263bcb397545391851f92e271a632cc9c16b300"

  url "https://github.com/cataWalter/pinger/releases/download/v0.54/Pinger-0.54-macos-universal.dmg"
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
