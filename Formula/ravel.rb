class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.8/ravel_v0.3.8_darwin_arm64.tar.gz"
      sha256 "e801f15de5bc717fa28b4eaf03d6a7f0f20172302cc8e56105b3a4bbdf5f18f1"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.8/ravel_v0.3.8_darwin_amd64.tar.gz"
      sha256 "090881279607ac0a0ad4851c36934ccee559a118a0ff6201298fc4505647a41c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.8/ravel_v0.3.8_linux_arm64.tar.gz"
      sha256 "7696d12e58207a869f6ccfa16c8d71fbabe562c4cb624828a5a0c41f70b8ceff"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.8/ravel_v0.3.8_linux_amd64.tar.gz"
      sha256 "cf85e6060049fea30e320f85c68daa3cbb0acba457d1a4cd5d6b9c32bd33461d"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
