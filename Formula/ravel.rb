class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.3/ravel_v0.1.3_darwin_arm64.tar.gz"
      sha256 "009867a67b2c919a2931aa36c1822036796e1f8f4ce146feb94c92d9e0f11533"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.3/ravel_v0.1.3_darwin_amd64.tar.gz"
      sha256 "0388cc57954c55ce8d8f218d25f13c81beca3899275e430ff2d0659119c7a795"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.3/ravel_v0.1.3_linux_arm64.tar.gz"
      sha256 "ba226934ffbdbcc12609ca4bc59955aee91039de272ed1a7c871c19e5cca2b4e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.3/ravel_v0.1.3_linux_amd64.tar.gz"
      sha256 "4bc6d9e0a9448d1beb8edc1eb3636dc53474e5b29d7821617176581a3d8f1c09"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
