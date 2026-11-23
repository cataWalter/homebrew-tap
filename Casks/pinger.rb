cask "pinger" do
  version "0.49"
  sha256 "d7d1565b02bd89322cf1868eb7a2fe1ce153ac62beeba75b5cd8f9fe4f197eea"

  url "https://github.com/cataWalter/pinger/releases/download/v0.49/Pinger-0.49-macos-universal.dmg"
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
