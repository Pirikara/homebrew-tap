class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.7/ravel_v0.1.7_darwin_arm64.tar.gz"
      sha256 "f1cb8bf8342951fd3e4ece474d11abc093d092b6dd1eb7311dc86a90171e643e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.7/ravel_v0.1.7_darwin_amd64.tar.gz"
      sha256 "b5588a077ff35e9fbf7f3d218e6c221d0e67b7b913c71536b572007c25cbe734"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.7/ravel_v0.1.7_linux_arm64.tar.gz"
      sha256 "4d305ff8d5a31367218aa3b9434b30a4af1f0d5b1d36fdb800c882b3955fcf0d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.7/ravel_v0.1.7_linux_amd64.tar.gz"
      sha256 "d2d683d7ceba3a9455b7dad7f7d56a976cd05009d0b75980dba9858203909cbd"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
