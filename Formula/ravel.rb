class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.40"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.40/ravel_v0.3.40_darwin_arm64.tar.gz"
      sha256 "6e3fc8095fa21a26c94c212c7a7e7c4a7310d9c1e7c4b8e3e9d1228bf0e409cd"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.40/ravel_v0.3.40_darwin_amd64.tar.gz"
      sha256 "47e0f6b5d261feeda53272ca8810fd4f0e887197ab79f17b05f1674b0a478160"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.40/ravel_v0.3.40_linux_arm64.tar.gz"
      sha256 "7ad43b9cbf23aab4422245e4246dc766f38bb78a68b5f548ab4275d379f21738"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.40/ravel_v0.3.40_linux_amd64.tar.gz"
      sha256 "937ae75d8143da8a30c60a0128ec9d08640d646e9fe0659c40fca2fb2950406f"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
