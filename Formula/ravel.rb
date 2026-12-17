class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.18"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.18/ravel_v0.3.18_darwin_arm64.tar.gz"
      sha256 "8ab92f02d461cc0913a23674eaa90d2581614bacb29c4b6d647848f21ca7a148"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.18/ravel_v0.3.18_darwin_amd64.tar.gz"
      sha256 "74c174e614c156c1c025333d4ce251f733bcc5ed159810022ad7be8b9b9914ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.18/ravel_v0.3.18_linux_arm64.tar.gz"
      sha256 "77dce54d511877fd8b050b97739cf5b9593d97c2c6285ed8842998a75aea7fa9"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.18/ravel_v0.3.18_linux_amd64.tar.gz"
      sha256 "eb1ea034aab0fb0e49ddcfd52109a4f70c6d0cf3c610ae5431dfdf0b53d98a6e"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
