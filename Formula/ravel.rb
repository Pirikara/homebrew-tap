class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.12"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.12/ravel_v0.3.12_darwin_arm64.tar.gz"
      sha256 "f281bee433e70567f7a8b8e7008204562319b97a9a94575d3be769ce239d9515"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.12/ravel_v0.3.12_darwin_amd64.tar.gz"
      sha256 "789c9fb5a36de40f86c48fae873abc7f6107b1d5d36861cfa7ddedcb2c1fa476"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.12/ravel_v0.3.12_linux_arm64.tar.gz"
      sha256 "dbdb69ea5e89e1562be1ca9dfd2f6f60f2cb145a50e2ad1353cf37b8b41ec56d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.12/ravel_v0.3.12_linux_amd64.tar.gz"
      sha256 "ae3020ed2fdbebe8465373ed55c354330bde42d4a2487dbd7e433a9940a1dc2e"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
