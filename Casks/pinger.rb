cask "pinger" do
  version "0.55"
  sha256 "807ef7c28df4e5dd80a2561f17e7faabd4d918c7e2d9736c292246ef62da8db7"

  url "https://github.com/cataWalter/pinger/releases/download/v0.55/Pinger-0.55-macos-universal.dmg"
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
