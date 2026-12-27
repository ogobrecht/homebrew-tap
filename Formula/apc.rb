class Apc < Formula
  desc "Manage a local Podman pod from an apc.toml project configuration"
  homepage "https://github.com/ogobrecht/apc"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.4.0/apc-v0.4.0-darwin-amd64.tar.gz"
      sha256 "9a2e3d7826008f8f9ee995f83d04cd39fc3ac1f585d8a8325fd7d7fc1f806f08"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.4.0/apc-v0.4.0-darwin-arm64.tar.gz"
      sha256 "b6abcd8953d8aa3020444c33853ed393653db4d1c4557fe5e6ea8040a248b4fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ogobrecht/apc/releases/download/v0.4.0/apc-v0.4.0-linux-amd64.tar.gz"
      sha256 "e558cd39ef476b990440ad9b6a3d6ef6112ecec3431492dd0290c58d732bc6d9"
    end
    on_arm do
      url "https://github.com/ogobrecht/apc/releases/download/v0.4.0/apc-v0.4.0-linux-arm64.tar.gz"
      sha256 "8fef03356f436a68f9fcc62cff0081077e5ecf172af9ecf223e4ffd308350cfa"
    end
  end

  def install
    bin.install "apc"
  end

  test do
    assert_equal "apc version #{version}", shell_output("#{bin}/apc --version").strip
  end
end
