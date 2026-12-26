cask "covee" do
  version "0.2.5"
  sha256 "835bf4a7bf65ee0fcd49bac9feceea9864502b83e673045631e1f0b464a59349"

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
