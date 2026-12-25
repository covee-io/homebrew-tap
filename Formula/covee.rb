class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.1/covee_0.2.1_darwin_arm64.tar.gz"
      sha256 "6c5c3c83c1feddd621f1548fe5436200f8163e9bea4c9c3ead59a206f05e3c98"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.1/covee_0.2.1_darwin_amd64.tar.gz"
      sha256 "61287845437e232ea9d2b053ba583af7772cce4e854697f568825794fed27e15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.1/covee_0.2.1_linux_arm64.tar.gz"
      sha256 "89422613490080fb8f18251e378efcc473be15142cf50716695f0b8c558c2431"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.1/covee_0.2.1_linux_amd64.tar.gz"
      sha256 "5647579fdbd7f5f9367fc4780ebae1252f7f644973d0f62e308f28aaa42ac609"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
