class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.34"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.34/ravel_v0.3.34_darwin_arm64.tar.gz"
      sha256 "939d162c26fd80131baaf960a8aafc48686e4c29a586bd56563adda7c815b540"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.34/ravel_v0.3.34_darwin_amd64.tar.gz"
      sha256 "e503fbec12875d3ca8977ba9068c372d8c904ca980d51fb9a4f5de0aff465f0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.34/ravel_v0.3.34_linux_arm64.tar.gz"
      sha256 "424a8da069f34f5d452b21a0f54f6b45b004684b6d719a7649ce46163c53b3d7"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.34/ravel_v0.3.34_linux_amd64.tar.gz"
      sha256 "b2d5d8f045b5f73552338f1b4e293f49a9db1433589550fc0183643e1136c3fa"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
