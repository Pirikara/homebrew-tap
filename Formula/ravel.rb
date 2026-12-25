class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.36"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.36/ravel_v0.3.36_darwin_arm64.tar.gz"
      sha256 "c49ecfe98415da540909ffd9499864f655772e62eb260779ac8735c69ec1964f"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.36/ravel_v0.3.36_darwin_amd64.tar.gz"
      sha256 "68b22f31f123dce75f6496e10c1401fe4a991ebf6656c9d2a014c082d2262325"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.36/ravel_v0.3.36_linux_arm64.tar.gz"
      sha256 "ceb7d8b8b6bf80f909b61939f54c54bdac81320ff3564168e311c7906b3f28b3"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.36/ravel_v0.3.36_linux_amd64.tar.gz"
      sha256 "dc603ad4974a4e0e94b24882b0fb838346c3d78e30cada694f3c42ba6e2a5907"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
