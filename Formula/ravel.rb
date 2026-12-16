class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.15"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.15/ravel_v0.3.15_darwin_arm64.tar.gz"
      sha256 "4db56e80c50b8d8bdbdc58a91666d39bd602e3a4d5c47284fbe3223d8bf08b8c"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.15/ravel_v0.3.15_darwin_amd64.tar.gz"
      sha256 "f9bcc6800afe385ed1c441eb236ac7c828edfc932bcedca228c2e6d3e76b402e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.15/ravel_v0.3.15_linux_arm64.tar.gz"
      sha256 "6681337a07f64b5bcb946349d27e8dc55ff59a1ef8cbe7639aadb0f026c045d9"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.15/ravel_v0.3.15_linux_amd64.tar.gz"
      sha256 "1a8fa4d53a461ccaf895ffbdf94766897c67784a9bed706ff4621ed3357b8fc2"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
