cask "pinger" do
  version "0.58"
  sha256 "b1095fa761c14706cc24c91a82c87f0441288bb485537daf175a3a487b83c313"

  url "https://github.com/cataWalter/pinger/releases/download/v0.58/Pinger-0.58-macos-universal.dmg"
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
