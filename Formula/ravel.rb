class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.2.0/ravel_v0.2.0_darwin_arm64.tar.gz"
      sha256 "9dafbb6e86aeb93e27c03ed942b959c6620c4228eaf6f830f8274e36d33ffa0d"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.2.0/ravel_v0.2.0_darwin_amd64.tar.gz"
      sha256 "6d3f99d57a6b328ce7c9054c6c322179d4f95b6883024ebc2007c3823ea6f172"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.2.0/ravel_v0.2.0_linux_arm64.tar.gz"
      sha256 "5bdfb29a7619863bf47add67d824023045eb3f2233d6d2b343e93ca75612d618"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.2.0/ravel_v0.2.0_linux_amd64.tar.gz"
      sha256 "4460d75fcc9623f32e0f99ea213c1330429a6712a3cc1070e02c89c152047f75"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
