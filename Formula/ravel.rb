class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.11/ravel_v0.3.11_darwin_arm64.tar.gz"
      sha256 "730171fbd382c60c095f0698627c6ae11aaa650015673ab7c7e71ebe2d59db15"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.11/ravel_v0.3.11_darwin_amd64.tar.gz"
      sha256 "b80741e3f9f9d253fc48cf615188588282f25c86774f8751e5c5ff6f4b77b7d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.11/ravel_v0.3.11_linux_arm64.tar.gz"
      sha256 "293062fe4db20e3225325520a2923a4a3ab5631b24f45a24eff214232bec08a1"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.11/ravel_v0.3.11_linux_amd64.tar.gz"
      sha256 "22ef5d91d051b3874a5192df7700cf7380ebe4e183cb5f922513dab0c85e2fc8"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
