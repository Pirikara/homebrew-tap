class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.14"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.14/ravel_v0.3.14_darwin_arm64.tar.gz"
      sha256 "68a55544de5d1ab5ec13f4e111a0654bc4814a3ad9a2d6077267ba51eb3bba5d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.14/ravel_v0.3.14_darwin_amd64.tar.gz"
      sha256 "34429328bcd721e686c163889fba840689bf693f3c3d640cb8c05efa4ef1e99a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.14/ravel_v0.3.14_linux_arm64.tar.gz"
      sha256 "67c82c851959f2fb6f73db23d5fed9bf2518f2d960ec8698eaf54a66e5c70851"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.14/ravel_v0.3.14_linux_amd64.tar.gz"
      sha256 "e4aaadb53b9e6bae709ea839b9d923ec43e8901620ef3c9b774e5a7c1fb4dba3"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
