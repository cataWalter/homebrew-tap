cask "pinger" do
  version "0.52"
  sha256 "21f63c504376a74e322dbaa3f3b4f2f15fb728119f75c209eedd21d4bede57df"

  url "https://github.com/cataWalter/pinger/releases/download/v0.52/Pinger-0.52-macos-universal.dmg"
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
