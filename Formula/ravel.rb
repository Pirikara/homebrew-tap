class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.32"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.32/ravel_v0.3.32_darwin_arm64.tar.gz"
      sha256 "caa55550c63cdfe141aeaa21603cc689a4a9d57fc10467ab33fb84219afe68b1"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.32/ravel_v0.3.32_darwin_amd64.tar.gz"
      sha256 "69618d53ca9d4d49cfc4dbbe9b4b4a2627fdb335a20a9ff3f20082eda4e95aeb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.32/ravel_v0.3.32_linux_arm64.tar.gz"
      sha256 "804914503f348e74614bb7de7afc5228323dc157e02d5ad2d4cdd37222107415"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.32/ravel_v0.3.32_linux_amd64.tar.gz"
      sha256 "ab72f4c723dcb64c74a7a2d392fb3c356c4f6fd2d8aa1ab5e71dee301c8dc85b"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
