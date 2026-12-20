cask "pinger" do
  version "0.59"
  sha256 "6321efa79588e6ef0886ef5031d54fc1a52e8d370fb2119c12aa413ccabbcb2a"

  url "https://github.com/cataWalter/pinger/releases/download/v0.59/Pinger-0.59-macos-universal.dmg"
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
