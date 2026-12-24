class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.0/covee_0.2.0_darwin_arm64.tar.gz"
      sha256 "c6352180704db680ada229b236a094568636d1854884daed2e5c073080f78e01"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.0/covee_0.2.0_darwin_amd64.tar.gz"
      sha256 "9459e3dafcc88d84677de932e91290f0f4bd03f49a6f8bbe21c9da2b802fad88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.0/covee_0.2.0_linux_arm64.tar.gz"
      sha256 "e2aa87331a25da830d000bf930b89c7e03ffc6ff98c46670e31d3e76f2ed5f8e"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.0/covee_0.2.0_linux_amd64.tar.gz"
      sha256 "fc1ecb40b0da7238e0ac389d716d76156a804840428630e25d49d433197ab74c"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
