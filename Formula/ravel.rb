class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.4/ravel_v0.3.4_darwin_arm64.tar.gz"
      sha256 "e1a9593b046d64ee556155d1fca9f14780d68c61daadee3be7405df29831fbbf"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.4/ravel_v0.3.4_darwin_amd64.tar.gz"
      sha256 "4a980070d853edc811360379fd063c33d568d8e2c493a1d3e5ddb92d9331a53e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.4/ravel_v0.3.4_linux_arm64.tar.gz"
      sha256 "9d75d5e378418266e3c45f6b6f1f3d5e9f289272e74f23a463f67fd295c45b76"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.4/ravel_v0.3.4_linux_amd64.tar.gz"
      sha256 "9f17c6dc3cb139ee5d145dbe4b04d00e7a814201deeb0b7bdc330fb69e2f10e0"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
