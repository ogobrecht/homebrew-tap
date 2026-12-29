class Apc < Formula
  desc "Manage a local Podman pod from an apc.toml project configuration"
  homepage "https://github.com/ogobrecht/apc"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.6.0/apc-v0.6.0-darwin-amd64.tar.gz"
      sha256 "883333334a17bb0d6315d203b913bfc7bd5aff561c20823cf12381395adc8550"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.6.0/apc-v0.6.0-darwin-arm64.tar.gz"
      sha256 "17a1625e08bc30e5526da64223e64d88e0735b7c4fe9e7db5587973b05661168"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.6.0/apc-v0.6.0-linux-amd64.tar.gz"
      sha256 "71238ac63ea550bdc8e7d1e26f04396e9e3d662b0c342f30119136e376ece5e4"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.6.0/apc-v0.6.0-linux-arm64.tar.gz"
      sha256 "14252840f8ab6e7fc8662665a6368113c3f952845b0f806638e9eddb9e96d1e7"
    end
  end

  def install
    bin.install "apc"
  end

  test do
    assert_equal "apc version #{version}", shell_output("#{bin}/apc --version").strip
  end
end
