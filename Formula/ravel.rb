class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.0/ravel_v0.3.0_darwin_arm64.tar.gz"
      sha256 "1efab25018bf7896552db3489a4c1864c29f8a05a4163215d1aa96ba3d2ee7f5"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.0/ravel_v0.3.0_darwin_amd64.tar.gz"
      sha256 "b238663550843820d01e983632ac484d6a2147046d5f53b7eb2a0bf125f6a48e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.0/ravel_v0.3.0_linux_arm64.tar.gz"
      sha256 "f19948d910adf0ed3c7be633e084b75dee5973ddbe20519577b99f9271e1a4f4"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.0/ravel_v0.3.0_linux_amd64.tar.gz"
      sha256 "c7dafb3029de9f53265852dee1c13960f0f630b37fbe386ad3a5a3509e6b3a21"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
