class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.4/ravel_v0.1.4_darwin_arm64.tar.gz"
      sha256 "667c84edd53e278cc07b0ae010a221462a677a2c96901bfb4c42519f052a002f"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.4/ravel_v0.1.4_darwin_amd64.tar.gz"
      sha256 "53311bb4bad12fb59a1b461243cd6aa7aba839996c26613d6f8e1be290caf806"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.4/ravel_v0.1.4_linux_arm64.tar.gz"
      sha256 "4110e73c994239845884ed66b78e79e7a33f223e58ed1c2155a5f42f07e008a3"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.1.4/ravel_v0.1.4_linux_amd64.tar.gz"
      sha256 "a04a9784127757f571992fd8c53916c3a8be6ba202f8a94051f615e6fba2a53a"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
