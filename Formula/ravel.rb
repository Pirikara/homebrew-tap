class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.2/ravel_v0.3.2_darwin_arm64.tar.gz"
      sha256 "e6a01297e9e489a3a0b6e6956e7b53c570660fe20bd062a8923f4636c733e7b3"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.2/ravel_v0.3.2_darwin_amd64.tar.gz"
      sha256 "1bb28fb14123c9901cd7037b2a661fe0c89e864b0e05d5a451520ac1cfbe4f2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.2/ravel_v0.3.2_linux_arm64.tar.gz"
      sha256 "9c29d1bfebbb0e7f63a315df5fd4bb2ba08f20432ed79af247e91d9a8dc86de2"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.2/ravel_v0.3.2_linux_amd64.tar.gz"
      sha256 "6ed9d2fd990c844d6632ed7d43a5bbbed92ae2de417f1f32a5ed476d4d038d9a"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
