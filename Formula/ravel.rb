class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.28"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.28/ravel_v0.3.28_darwin_arm64.tar.gz"
      sha256 "329ea00d8d49e07948202e56fce38e9c7412052a439bcc0e8eba4f11f6000357"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.28/ravel_v0.3.28_darwin_amd64.tar.gz"
      sha256 "65026af117c46284dcec736aee0ea929f6b40ab3703d3c2278ee6cb0a57f8441"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.28/ravel_v0.3.28_linux_arm64.tar.gz"
      sha256 "8c0e14776e5d040684f00977d0fa127c2f96b464e6a1feca99185ffc61f3aed8"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.28/ravel_v0.3.28_linux_amd64.tar.gz"
      sha256 "6118759709b9c23e1457ad07677398c8fa18482abc58400ed545d4df531dca2e"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
