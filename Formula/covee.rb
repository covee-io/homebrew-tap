class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.2/covee_0.2.2_darwin_arm64.tar.gz"
      sha256 "a7f7a86da542b7ec3258d97c0f6b69bba49402536577ffafea0c070dd4da296d"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.2/covee_0.2.2_darwin_amd64.tar.gz"
      sha256 "9c79212e5cdc331100fd0555b0cc00889acf080d5a2cf17e1f6b9d7a0d0983c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.2/covee_0.2.2_linux_arm64.tar.gz"
      sha256 "ceaa92daf7569e1d0903520a38ed9cca5856f979be074826da5e8f50456b2337"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.2/covee_0.2.2_linux_amd64.tar.gz"
      sha256 "51120bcf07d8a390b8b864589ccb579842501d3a801677ae11c461eb8a97bac3"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
