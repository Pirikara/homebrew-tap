class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.38"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.38/ravel_v0.3.38_darwin_arm64.tar.gz"
      sha256 "699ce97240d99cbc580aa0f0060b48dae630b45fb15f1fe4f405614d5729ccce"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.38/ravel_v0.3.38_darwin_amd64.tar.gz"
      sha256 "ddf56f504110608efc78d042fa2968d3587ee0103bb33e8eabfe4dece5f6b87e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.38/ravel_v0.3.38_linux_arm64.tar.gz"
      sha256 "f6c01f10d3e9db869a50c823fb2b6f132bfe44a20e69f40645134685764954e7"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.38/ravel_v0.3.38_linux_amd64.tar.gz"
      sha256 "ad49ca15ca1fc0025757d34b3e578c12411d56b409a1f7de8cf1d5de73cdabb8"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
