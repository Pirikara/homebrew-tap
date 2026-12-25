class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.37"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.37/ravel_v0.3.37_darwin_arm64.tar.gz"
      sha256 "cf303e9949d3ba97c18c794d8f9093d82a918cb6e031ae5ce7e37d7fed3ab570"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.37/ravel_v0.3.37_darwin_amd64.tar.gz"
      sha256 "029c6ce03566a9dd55fe882bf0d3a59b2e07d7f8cf984b9393d5762baf5d6d61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.37/ravel_v0.3.37_linux_arm64.tar.gz"
      sha256 "663c37e0946a8e145ee2a6b1aa9e89855d5994dd883d46711b28fab6a1e7fb7b"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.37/ravel_v0.3.37_linux_amd64.tar.gz"
      sha256 "d5a8c461f7acd6609bfe457dc55b00152d904cb9bbd1a9fb81dd1a4926d0c522"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
