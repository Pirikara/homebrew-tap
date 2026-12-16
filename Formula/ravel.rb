class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.16"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.16/ravel_v0.3.16_darwin_arm64.tar.gz"
      sha256 "dd57de9974901c05ee7fea00c3d09f38055d2ba2be4e17e40c6917a791d020cd"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.16/ravel_v0.3.16_darwin_amd64.tar.gz"
      sha256 "d3a0e3a7f6c66aaabbf198c1d2b0bc949724fe3f402cba4be6a28d2be89257cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.16/ravel_v0.3.16_linux_arm64.tar.gz"
      sha256 "3834e1602c119c6b5acf14e38744ffbcba4efb53a119c3aa70fc63ddaa595d6a"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.16/ravel_v0.3.16_linux_amd64.tar.gz"
      sha256 "a7f12accd63b3282f03661ecaa13b719eb14310dc1fae02035ee916653369aa9"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
