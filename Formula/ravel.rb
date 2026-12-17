class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.19"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.19/ravel_v0.3.19_darwin_arm64.tar.gz"
      sha256 "29b0d256ab4aa52861dfe3393e4bd49f511141dcd3b96c0db9096bafb22c18c0"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.19/ravel_v0.3.19_darwin_amd64.tar.gz"
      sha256 "25ed60d409a5cb42b83ceab287744d8fa9fd288bf3aca159f41a539cbf7499ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.19/ravel_v0.3.19_linux_arm64.tar.gz"
      sha256 "bbe03b8825b678330ba217b563f96443141b979fa8cadb460d71e44dda27707e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.19/ravel_v0.3.19_linux_amd64.tar.gz"
      sha256 "048f23a68409820ff6e9d25c4afa98d0e0935f5a103984cc4f5f19aa4d45792b"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
