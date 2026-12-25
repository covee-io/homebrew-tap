cask "covee" do
  version "0.2.2"
  sha256 "ac8c8e7c5d900c9d9863d8bbd76012d4499c3f062b0f907a6fbf998dff3c796b"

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
