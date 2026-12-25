cask "covee" do
  version "0.2.1"
  sha256 "4192072979ac94eaa94b7645ddfa5aafd41a32ee8e74f8efd114c17a133d32c5"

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
