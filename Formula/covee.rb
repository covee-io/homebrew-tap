class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.3/covee_0.2.3_darwin_arm64.tar.gz"
      sha256 "5867f249b2d640748380e84e3aaa2cdea191a9e67ad77c9fde312b5285a3c0c7"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.3/covee_0.2.3_darwin_amd64.tar.gz"
      sha256 "a41f120368a2e8aa61b9a3db2c260cb48077df5843229d5db631ec85df6c509b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.3/covee_0.2.3_linux_arm64.tar.gz"
      sha256 "c0e562767206427d579d2433b3126d4e187dc11b29d7dc9f9f3afc8695a70c91"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.3/covee_0.2.3_linux_amd64.tar.gz"
      sha256 "013c57eaa5be8f35b013d99873e2288100022dfb3a535754ea6fb2004bba5ec8"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
