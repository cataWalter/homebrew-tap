cask "pinger" do
  version "0.50"
  sha256 "144f885c97bdfc03767b8c4c5dc96a7679b504879507fd6c8bfc3ed05afdea74"

  url "https://github.com/cataWalter/pinger/releases/download/v0.50/Pinger-0.50-macos-universal.dmg"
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
