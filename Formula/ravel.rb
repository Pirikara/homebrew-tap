class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.7/ravel_v0.3.7_darwin_arm64.tar.gz"
      sha256 "bb4741c928bf40e48098366aede7b2713449ff402f46b8b6c4cca5892b51cb22"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.7/ravel_v0.3.7_darwin_amd64.tar.gz"
      sha256 "c47fca0b32f10409e8601b089a1f9416cee007cbd74c4398f35de06d4296e3f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.7/ravel_v0.3.7_linux_arm64.tar.gz"
      sha256 "209d28c982d29d4d9d161749edb8c19f613caa91fe6d9d1d71aca6e0c0b4f16f"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.7/ravel_v0.3.7_linux_amd64.tar.gz"
      sha256 "eba2ef96921ba93f9e434ed610394005a11fdcbdf7cf0f9e0b2a5479d34dacdb"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
