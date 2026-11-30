class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.5/ravel_v0.1.5_darwin_arm64.tar.gz"
      sha256 "26523733276390c690153aa32b910227966a9cb0998abba43e92830867e8f269"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.5/ravel_v0.1.5_darwin_amd64.tar.gz"
      sha256 "a2bf9410da37b0ee81096177fe77fd9e1e1515124bc402d20b9e462d1afbbd69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.5/ravel_v0.1.5_linux_arm64.tar.gz"
      sha256 "583cef2d015a1d0363359d697575eb7e6d8023e24d6da00ddb94a355a581b06e"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.5/ravel_v0.1.5_linux_amd64.tar.gz"
      sha256 "36197a12634e132e8d642258c4758a23d302ce1a8aeeac5ea917240492ebb4e6"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
