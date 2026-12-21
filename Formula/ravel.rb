class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.27"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.27/ravel_v0.3.27_darwin_arm64.tar.gz"
      sha256 "fe988f3c133514eecbef2a1084091ee1bf444ef2adce6d14300ba4c4348dd89a"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.27/ravel_v0.3.27_darwin_amd64.tar.gz"
      sha256 "704f8c5e9e89b1d083fb6b26a06f0e2aa0a2bbe21b6d59b48be4e7679a50d6c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.27/ravel_v0.3.27_linux_arm64.tar.gz"
      sha256 "5fd7d175e066a65d69a105b5c316a69f3a00c840f80b925b9858a240da52c9c2"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.27/ravel_v0.3.27_linux_amd64.tar.gz"
      sha256 "249563960a26866f5d123d5f2ce6fae04810fc7a3372ef68f97fe8de2947ad23"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
