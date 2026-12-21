cask "displaypilot" do
  version "1.3.0"
  sha256 "8a44a3f9703d5b449b45d23db98676db9324fffc34b36e1a3893ccc6af92ea74"

  url "https://github.com/cataWalter/DisplayPilot/releases/download/v#{version}/DisplayPilot-#{version}.zip"
  name "DisplayPilot"
  desc "Menu bar app that turns the built-in display off while keeping keyboard and speakers working"
  homepage "https://github.com/cataWalter/DisplayPilot"

  depends_on macos: :ventura

  app "DisplayPilot.app"

  zap trash: [
    "~/Library/Preferences/com.ronald.DisplayPilot.plist",
    "~/Library/Application Support/DisplayPilot",
    "~/Library/Application Support/InternalDisplayOff",
  ]

  caveats <<~EOS
    DisplayPilot is ad-hoc signed and not notarized by Apple. If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/DisplayPilot.app
  EOS
end
