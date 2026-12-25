class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.33"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.33/ravel_v0.3.33_darwin_arm64.tar.gz"
      sha256 "7e00313dda4ab7e676fedd423d98e16c85caee9df084b60ba39f30d6581d6437"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.33/ravel_v0.3.33_darwin_amd64.tar.gz"
      sha256 "9d684b85bfa53903c1e9a2cf85355a51a63396b6f19246c6615a0f30db42e820"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.33/ravel_v0.3.33_linux_arm64.tar.gz"
      sha256 "9ac39556db4332d2abcc1bc2129c33cf58e2466c48506e1b7c7caca218135294"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.33/ravel_v0.3.33_linux_amd64.tar.gz"
      sha256 "183c470aed4c0e17c60ebedceac3f1972cd01fd3ad9cc0222055a5c5d4d645b7"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
