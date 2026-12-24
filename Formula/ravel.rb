class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.31"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.31/ravel_v0.3.31_darwin_arm64.tar.gz"
      sha256 "888d60669ed7d220e9f8f82c0284fca4290cf14391b233b15e5f44892b91f951"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.31/ravel_v0.3.31_darwin_amd64.tar.gz"
      sha256 "b7def552c917aa80b0ab86012b524deb842672845fa6227f81f45de80c0b6a2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.31/ravel_v0.3.31_linux_arm64.tar.gz"
      sha256 "94e8fdff147dd8cd8dfc61b9a739ad627108ec129782eaf11871718b1d423d44"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.31/ravel_v0.3.31_linux_amd64.tar.gz"
      sha256 "32b683a5dcbb2b4805a34072504039c5d9fd1346c9cfc4ecf907d0a0167a35ae"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
