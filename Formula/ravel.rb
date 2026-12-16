class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.10"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.10/ravel_v0.3.10_darwin_arm64.tar.gz"
      sha256 "4dd814b64cae66d4f92ea86ba312a6047156f222dc733738575b003b0106961d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.10/ravel_v0.3.10_darwin_amd64.tar.gz"
      sha256 "d3ea4210af771c3707e7a4907969adec7904ecf6fa1a54cf38b698dd9ae11969"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.10/ravel_v0.3.10_linux_arm64.tar.gz"
      sha256 "08182b0c97ab39861de2c14e736ab17eeb2cd567d2a0caef5eaf431a6eb1093d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.10/ravel_v0.3.10_linux_amd64.tar.gz"
      sha256 "9b7dd2f2e4f9cd87837999bedcb45aa175d0b43d1162b3c5ca809eadb0c5d686"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
