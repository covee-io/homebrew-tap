cask "covee" do
  version "0.2.4"
  sha256 "d21d0d4b8ff82ce652860fee99c4d9b4155d70e4d3a23911b0f8c9047fda391e"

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
