class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.17"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.17/ravel_v0.3.17_darwin_arm64.tar.gz"
      sha256 "7cdccf447e345e20cbc172157a625ffd09256df1194b9c91c223dec449e129bd"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.17/ravel_v0.3.17_darwin_amd64.tar.gz"
      sha256 "a9902bb943570a8df22269432e418474eb1ed06e4ebc800ae07fd1342dc85bde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.17/ravel_v0.3.17_linux_arm64.tar.gz"
      sha256 "707429ba35aaa6744cf90e7c68d7c74f5af0eeb8feeeeb07aa2c3d9cdfd71436"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.17/ravel_v0.3.17_linux_amd64.tar.gz"
      sha256 "7cba4af3c7c8b2a27af64b1c2cad7a1982e57128d83d39a9636c47114cc30b5d"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
