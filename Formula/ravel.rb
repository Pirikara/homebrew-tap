class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.9/ravel_v0.3.9_darwin_arm64.tar.gz"
      sha256 "0ae5f09688dfcd3d3c59f14fac6ee41b9e212a308bd6992367177d3cab1b87c4"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.9/ravel_v0.3.9_darwin_amd64.tar.gz"
      sha256 "a151db967f432f528613ea1ad633c3c6c1e0a9a19165533244bee898765ba78b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.9/ravel_v0.3.9_linux_arm64.tar.gz"
      sha256 "7391dfde660f87d35eca6ae73283fe147aaa176cd38895fabd252ab9d6b490ed"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.9/ravel_v0.3.9_linux_amd64.tar.gz"
      sha256 "e1a50930774fa8f3f17b4527dd7a81f5f9acc37028060c8996b27f97a257c7b9"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
