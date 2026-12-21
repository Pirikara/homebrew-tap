class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.25"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.25/ravel_v0.3.25_darwin_arm64.tar.gz"
      sha256 "ba6e3ef0e46682cbd39b6c6c464491d450b951643128953523d97f0ca1ef6d9a"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.25/ravel_v0.3.25_darwin_amd64.tar.gz"
      sha256 "18946d70a3e619e23ae82dde4c0e5047da39887f77cafb5faf1f276dc098eedb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.25/ravel_v0.3.25_linux_arm64.tar.gz"
      sha256 "423b8f6495ffa8b9ba836e4dd2e03878610375bdb5a07cf368442f5c13bca669"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.25/ravel_v0.3.25_linux_amd64.tar.gz"
      sha256 "54f939e80aaec5e263a1ee6d3ce50f1ece9cf475d38daaedd5d45f6814ba1f29"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
