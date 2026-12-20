class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.24"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.24/ravel_v0.3.24_darwin_arm64.tar.gz"
      sha256 "b99fe5dbc6250f0d4791ff58633c692adf5cccf14d3e995f5ea1a3c45cb19ebe"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.24/ravel_v0.3.24_darwin_amd64.tar.gz"
      sha256 "51566d4e3098d572e0b41b2379ec1fd1235fff19e73e6e6b87e7dea31ac6353c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.24/ravel_v0.3.24_linux_arm64.tar.gz"
      sha256 "14f7e9bc0edca28aaa740edfdff144a0b659389dbe66a8171902c461263af7f5"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.24/ravel_v0.3.24_linux_amd64.tar.gz"
      sha256 "7f1a15266e562ffec3945a985f64cc75e7ca3832913a1034dfc5455f8d4c2de2"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
