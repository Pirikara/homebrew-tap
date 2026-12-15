class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.1/ravel_v0.3.1_darwin_arm64.tar.gz"
      sha256 "1ff3bd7715a4e50ec12f58cc2121b61c064a5e5aa9af5bff73fd5eb53aa6a551"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.1/ravel_v0.3.1_darwin_amd64.tar.gz"
      sha256 "7002aac34da9294e04970be1b70ef1bd4a9d0dbce2a1dd3c9d2f1805b32614b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.1/ravel_v0.3.1_linux_arm64.tar.gz"
      sha256 "a5d79a8aba3024726dc6277d33fee84adef2208c3248e4f198c0071385d4dad5"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.1/ravel_v0.3.1_linux_amd64.tar.gz"
      sha256 "77f8b607945346d7d569659b1828483e29df90ae2d1225b93dbc7508aebef12f"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
