class Covee < Formula
  desc "Build and run your own private network"
  homepage "https://covee.io"
  version "0.2.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.5/covee_0.2.5_darwin_arm64.tar.gz"
      sha256 "08fedd78bc4ae2d66cfc110e4764ab92a498f29e1e7168851d03f44d106f51a0"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.5/covee_0.2.5_darwin_amd64.tar.gz"
      sha256 "be2e80f5afebca882ed95b0703939bbd1429e4a23083e71d675c80cd1ccafb10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/covee-io/covee/releases/download/v0.2.5/covee_0.2.5_linux_arm64.tar.gz"
      sha256 "206d9ed6021cbc7f09ebf36a2c4a0c437bf389554ac3f0b5c9063a57e69305f2"
    end
    on_intel do
      url "https://github.com/covee-io/covee/releases/download/v0.2.5/covee_0.2.5_linux_amd64.tar.gz"
      sha256 "b8396526ac44924d54d76317bebe62a05763be5fda85015c9cd550787ba37c7c"
    end
  end

  def install
    bin.install "covee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/covee version")
  end
end
