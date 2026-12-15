cask "pinger" do
  version "0.53"
  sha256 "83c78489e10a02d1f1a5e9ceee0a0677767dfed07cf0b5839e7dbfd25adf7d82"

  url "https://github.com/cataWalter/pinger/releases/download/v0.53/Pinger-0.53-macos-universal.dmg"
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
