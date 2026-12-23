class Ravel < Formula
  desc "Generate evidence-backed SBOMs from projects and container images"
  homepage "https://github.com/Pirikara/Ravel"
  version "0.3.30"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.30/ravel_v0.3.30_darwin_arm64.tar.gz"
      sha256 "c95aaf20f93622b71d52741123b25dd38c5e0ba036654c582c69993fa9a328a6"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.30/ravel_v0.3.30_darwin_amd64.tar.gz"
      sha256 "d65e9f7fcb025109d75a9ccc353def1cf2be2c4361cc251ecabd8c2fe9503361"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.30/ravel_v0.3.30_linux_arm64.tar.gz"
      sha256 "a3edae069c457dafb8106c5e47149a076b286c067dba8d1c2caebd4c45488aed"
    else
      url "https://github.com/Pirikara/Ravel/releases/download/v0.3.30/ravel_v0.3.30_linux_amd64.tar.gz"
      sha256 "5c4459db6f47d4fbe9b8b17d6ed33682c900f0622f6a8640ae6ade10fc817015"
    end
  end

  def install
    bin.install "ravel"
  end

  test do
    assert_match "ravel v#{version}", shell_output("#{bin}/ravel version")
  end
end
