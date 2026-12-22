cask "pinger" do
  version "0.62"
  sha256 "0898b0c6a7869c71ea550fab1f77bb110aaf614f47ad8ec2b874fbc972d5cc3e"

  url "https://github.com/cataWalter/pinger/releases/download/v0.62/Pinger-0.62-macos-universal.dmg"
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
