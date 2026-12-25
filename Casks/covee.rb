cask "covee" do
  version "0.2.3"
  sha256 "40d254e9050ec82fc1defe2ec8a146254a143a801118cef4828c7815feaf2962"

  url "https://github.com/covee-io/covee/releases/download/v#{version}/Covee.dmg"
  name "Covee"
  desc "Connect to your own private network"
  homepage "https://covee.io/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Covee.app"

  # Covee updates itself in place (Sparkle); Homebrew leaves it alone.
  auto_updates true

  uninstall quit: "io.covee.macos"

  zap trash: [
    "~/Library/Containers/io.covee.macos",
    "~/Library/Preferences/io.covee.macos.plist",
  ]
end
