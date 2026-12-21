class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.26"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.26/ravel_v0.3.26_darwin_arm64.tar.gz"
      sha256 "8b1a3bd82ca3ddbe12344038ca558d2a5a955939dd37ea24cdabeac21fb91cbc"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.26/ravel_v0.3.26_darwin_amd64.tar.gz"
      sha256 "12b5a19155138bc905b0013162afef451a07c07ca1aa5c609c49e7cb73ca9dd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.26/ravel_v0.3.26_linux_arm64.tar.gz"
      sha256 "8cb5b0ea415e10d754f8c937b650fcfeffa6587a3c094c6072f0fc033b274f75"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.26/ravel_v0.3.26_linux_amd64.tar.gz"
      sha256 "d39466afe2cf224fb9fc1b18f7ec187750b22240410e85442afc9f2d52c0ec66"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
