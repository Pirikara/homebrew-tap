class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.6/ravel_v0.3.6_darwin_arm64.tar.gz"
      sha256 "bae4dc61787f451df899bf2a9f41f316db01cefe2582a1f7e8d07fe9a8803458"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.6/ravel_v0.3.6_darwin_amd64.tar.gz"
      sha256 "ac4a2b54ef312e7ec331c20c386e80d9211f54ec16e0c75f0442ea0822e61cf8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.6/ravel_v0.3.6_linux_arm64.tar.gz"
      sha256 "a44643591cf60cd5d3bfefa8fdf6f042c740949594b471d2ca37018601ecd5c8"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.6/ravel_v0.3.6_linux_amd64.tar.gz"
      sha256 "9735e4b330cefed14de7a843c4e1035089e671336b46a6490a49b10e88fab39b"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
