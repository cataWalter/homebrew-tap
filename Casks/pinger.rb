cask "pinger" do
  version "0.51"
  sha256 "a97c2d524401cd3c2f0abc3e68c8158cec0d7bb45d7a7c9af1af61518630d931"

  url "https://github.com/cataWalter/pinger/releases/download/v0.51/Pinger-0.51-macos-universal.dmg"
  name "Pinger"
  desc "Triage-focused Matrix desktop client with local AI assistance"
  homepage "https://github.com/cataWalter/pinger"

  depends_on macos: ">= :ventura"

  app "Pinger.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rd", "com.apple.quarantine", "#{appdir}/Pinger.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/gomuks-desktop",
    "~/Library/Caches/gomuks-desktop",
  ]
end
