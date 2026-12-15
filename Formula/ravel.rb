class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.3/ravel_v0.3.3_darwin_arm64.tar.gz"
      sha256 "b0d0d2a3d08c3e91c658da75f2c99274006f015c207862b9dbbac8cea9d3c196"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.3/ravel_v0.3.3_darwin_amd64.tar.gz"
      sha256 "4a29faf754944201ea1a3fd1f4af54a6080f6cb382f696edea94043f6acc85b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.3/ravel_v0.3.3_linux_arm64.tar.gz"
      sha256 "23bd42ec8c98b15433cc2d28ee28102d6625d395b6f16aed92dba527ffa67e4e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.3/ravel_v0.3.3_linux_amd64.tar.gz"
      sha256 "13447991ef3676c6c84220cf7b31945fb7e65eec5e4ef9c50c8ec2fd1c856f5c"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
