cask "displaypilot" do
  version "1.2.0"
  sha256 "97698c5741efdf0164d3c685164dc3228cee22e8922a91248cf7381f8988e978"

  url "https://github.com/cataWalter/DisplayPilot/releases/download/v#{version}/DisplayPilot-#{version}.zip"
  name "DisplayPilot"
  desc "Menu bar app that turns the built-in display off while keeping keyboard and speakers working"
  homepage "https://github.com/cataWalter/DisplayPilot"

  depends_on macos: :ventura

  app "DisplayPilot.app"

  zap trash: [
    "~/Library/Preferences/com.ronald.DisplayPilot.plist",
    "~/Library/Application Support/InternalDisplayOff",
  ]

  caveats <<~EOS
    DisplayPilot is ad-hoc signed and not notarized by Apple. If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/DisplayPilot.app
  EOS
end
