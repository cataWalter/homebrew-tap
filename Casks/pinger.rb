cask "pinger" do
  version "0.63"
  sha256 "ea0474d8bb13e2985a13b38cd2247b7b0c26aa309a9bee8614ebc5d6d83d5287"

  url "https://github.com/cataWalter/pinger/releases/download/v0.63/Pinger-0.63-macos-universal.dmg"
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
