class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.4/covee_0.2.4_darwin_arm64.tar.gz"
      sha256 "b94954c61e0357e02cbbd0b1da0858179ce51767b16b293d6ce348923a094987"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.4/covee_0.2.4_darwin_amd64.tar.gz"
      sha256 "db5b254314de089aaf8ef7bee80acbad3280d2bc3325f26756243213d4499dc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.4/covee_0.2.4_linux_arm64.tar.gz"
      sha256 "7296b464afb718c705630710620dee63271d5c5d5b2f773146e2a69c93afd3ee"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.4/covee_0.2.4_linux_amd64.tar.gz"
      sha256 "6f1c4af57ce54688f6dc4e5c032a1e6c459d92d92618cdf2c7ffa4e6e5df24eb"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
