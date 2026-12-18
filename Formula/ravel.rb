class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.21"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.21/ravel_v0.3.21_darwin_arm64.tar.gz"
      sha256 "7720d11cef959f6f056758fd18ea2c2eab975727f7bf5b4a8bc144e65b6eda6c"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.21/ravel_v0.3.21_darwin_amd64.tar.gz"
      sha256 "01eee4a33916fd883d64aab5fcf8ae416d223fcb5e9c48c421d2b7897e569129"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.21/ravel_v0.3.21_linux_arm64.tar.gz"
      sha256 "70278283599ec9aa6b1087c3305b9b676e51239f3698cb667b282a3f1614bed3"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.21/ravel_v0.3.21_linux_amd64.tar.gz"
      sha256 "aad33bcd2f8d64c4a00535fe24d871f33c2f0cab3e7cb2850f957c763348f3fa"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
