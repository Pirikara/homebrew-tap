class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.39"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.39/ravel_v0.3.39_darwin_arm64.tar.gz"
      sha256 "1f68f18eb4a4c8e856c32ccc20f0f3eb29798055bc8062876c52df725825b14b"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.39/ravel_v0.3.39_darwin_amd64.tar.gz"
      sha256 "2e2d9d442ca6960284cca59c4f6154bbcc278d4030384da2b10786dd25d1e8f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.39/ravel_v0.3.39_linux_arm64.tar.gz"
      sha256 "615b1b49478987bbfd5e169731a264f810f8130f447109541dbbfd3854c4f3c7"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.39/ravel_v0.3.39_linux_amd64.tar.gz"
      sha256 "ac1e1cbe5f25252656a4bc5abff9fe08e77c63d7be327d905a28d0b72e56999e"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
