class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.6/ravel_v0.1.6_darwin_arm64.tar.gz"
      sha256 "b22ca3da53ebb8d6ce85a70fbe2e201fcdf7cf603df6252eea6a8849394c27d9"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.6/ravel_v0.1.6_darwin_amd64.tar.gz"
      sha256 "da68559d89443a627bef67555beae76f11cd556f2607bee4aa140ed3b26774a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.6/ravel_v0.1.6_linux_arm64.tar.gz"
      sha256 "009b1618781752a69438d9f23f328327b0a0810fa52a0a02b61f82de09643a6e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.6/ravel_v0.1.6_linux_amd64.tar.gz"
      sha256 "d39ab2efa6188d85efae1ab7d51578f60f31cf95e9aed1e168bac5136f132541"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
