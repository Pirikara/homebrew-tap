class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.23"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.23/ravel_v0.3.23_darwin_arm64.tar.gz"
      sha256 "7000fa432d63ac3ed3e2f32f732a533fa3340741a91d975c6f97e76b0f7b6ad0"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.23/ravel_v0.3.23_darwin_amd64.tar.gz"
      sha256 "9df2d4097487cbb8f07dc1a32007cf7e861f2b54b50e9ac37d1c6c67da8c45ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.23/ravel_v0.3.23_linux_arm64.tar.gz"
      sha256 "384aa07a2c3400fde92a5842aec862b0400ce4c03f0d57733a9a4320361c6149"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.23/ravel_v0.3.23_linux_amd64.tar.gz"
      sha256 "7b7de5c897d56e78851e97226b836d7b21577bb276e6620039e8007cc1ea6cbb"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
