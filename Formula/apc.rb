class Apc < Formula
  desc "Manage a local Podman pod from an apc.toml project configuration"
  homepage "https://github.com/ogobrecht/apc"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.5.0/apc-v0.5.0-darwin-amd64.tar.gz"
      sha256 "54891bb278c669a1633b95d309750821c19cb5366c3df80a49f81570271fe9f0"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.5.0/apc-v0.5.0-darwin-arm64.tar.gz"
      sha256 "ce6814ab41146568e3e10e2c08cd3d2f4277ee38eb9b81a92f424d2c04eba713"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.5.0/apc-v0.5.0-linux-amd64.tar.gz"
      sha256 "a7ab48cefd243992a4f7bfd26b6cbe8d0cd082b60707c21326e6b3d0d13d7e2d"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.5.0/apc-v0.5.0-linux-arm64.tar.gz"
      sha256 "4635922fdc5f71adf54dfb45372194318450b8bf7bd8bbbcb42a0d259a608f34"
    end
  end

  def install
    bin.install "apc"
  end

  test do
    assert_equal "apc version #{version}", shell_output("#{bin}/apc --version").strip
  end
end
