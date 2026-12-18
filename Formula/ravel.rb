class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.22"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.22/ravel_v0.3.22_darwin_arm64.tar.gz"
      sha256 "e863d8687f6a29566e524b9e3ada19582d4bf8839ab00800d53f7ec131d37c9c"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.22/ravel_v0.3.22_darwin_amd64.tar.gz"
      sha256 "8d61941a0ebb94add14d848311b2886b9bc1c7ee071456249839419e8008c4e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.22/ravel_v0.3.22_linux_arm64.tar.gz"
      sha256 "2e7f543b5be8f1c15018f46e0c9379ba2e234f7b9babc575f14924d1fafadb80"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.22/ravel_v0.3.22_linux_amd64.tar.gz"
      sha256 "23938a6f44677eeb24d7d008689bdb291a3f58871c6ea5d79e5d0a136c41d85a"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
