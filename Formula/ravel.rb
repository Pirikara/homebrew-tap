class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.29"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.29/ravel_v0.3.29_darwin_arm64.tar.gz"
      sha256 "265f60a886a907fe5ddaa66449c94cc40fcb5d35afbce926669eec75fae6c7c8"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.29/ravel_v0.3.29_darwin_amd64.tar.gz"
      sha256 "404b2a656bb5499c3b53510446e5e10cf9edca66a1b1982c83f21156f01ada3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.29/ravel_v0.3.29_linux_arm64.tar.gz"
      sha256 "59abee82396252f563a1513a66887bb33d5aba9e6b42db42911f3a6196149a79"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.29/ravel_v0.3.29_linux_amd64.tar.gz"
      sha256 "ac34bc6f0fa39716d7a2b30e9119bbec7e3866072deb3d2f006ac871758aca77"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
