class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.35"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.35/ravel_v0.3.35_darwin_arm64.tar.gz"
      sha256 "df1f030b52ff9e8bddee07a57c43c33f6e969c912a3226deca21ab275031d5b4"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.35/ravel_v0.3.35_darwin_amd64.tar.gz"
      sha256 "b6b415ae6fa68f9b0086353fc1e038ac51ad5c0874f277848673ee0e695f8dc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.35/ravel_v0.3.35_linux_arm64.tar.gz"
      sha256 "dbc46e790744d81f2652f53a5b90bc5507a1b03046c37cbbf1ef3f2ccb25d7f2"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.35/ravel_v0.3.35_linux_amd64.tar.gz"
      sha256 "c12deedf253239aea9239d09299619e1892a2c66e2e2928d8935f6a4f6124402"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
