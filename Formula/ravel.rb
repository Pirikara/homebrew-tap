class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.13"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.13/ravel_v0.3.13_darwin_arm64.tar.gz"
      sha256 "068b2d67872c2322edbc2e3061920a3f81a3a6f897a2b50b8c8845b3a8f884ac"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.13/ravel_v0.3.13_darwin_amd64.tar.gz"
      sha256 "98e1d7ba8ad0a2d7f3600345619e59d7e2b324a9dbd0608485e1c1c5473e79cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.13/ravel_v0.3.13_linux_arm64.tar.gz"
      sha256 "fabb8fcdfc05de7301fb528aef01b1819c501b2c1941600e6ff4468b82666eb8"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.13/ravel_v0.3.13_linux_amd64.tar.gz"
      sha256 "fb25ef7aa03733aa0dc868e15968149e940d520788be53f599a152887c622989"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
