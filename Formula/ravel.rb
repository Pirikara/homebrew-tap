class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.5/ravel_v0.3.5_darwin_arm64.tar.gz"
      sha256 "aea332ccac0985b438dab9390fa7bd12c36c6da0759cb839a04c89b0527eb172"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.5/ravel_v0.3.5_darwin_amd64.tar.gz"
      sha256 "5fde32f94adb795fc2c7ace755d7b10328e36e40c7ccab31b079752607ba87ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.5/ravel_v0.3.5_linux_arm64.tar.gz"
      sha256 "6060bf7c661bd3bdab5e3a07369dfdc3bbd8ae3f46b5348f04a523bcadbae8cb"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.5/ravel_v0.3.5_linux_amd64.tar.gz"
      sha256 "ed5238d5bb4ddaf911619ae5659ff8ce2c30cf7dc2171709594e2c35d04e07a4"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
