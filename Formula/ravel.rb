class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.20"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.20/ravel_v0.3.20_darwin_arm64.tar.gz"
      sha256 "efa14a6751f6249a7387f023d61209bdb8eab0b8ce7f38aa836e3caa712538c0"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.20/ravel_v0.3.20_darwin_amd64.tar.gz"
      sha256 "fadf7e040328122cf8883cbf71779cd65eca353706d6bbaf1b0f1f83ba979b53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.20/ravel_v0.3.20_linux_arm64.tar.gz"
      sha256 "56e0f8a538d87d2ba1b0809b7ea703ea36abcef44420932bf6c0d4ede722e1a9"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.20/ravel_v0.3.20_linux_amd64.tar.gz"
      sha256 "484136c3a30a3222386e9d8ecb7d8419fc67d2d07ba501a8fe320e7de211b2f3"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
