class Faz < Formula
  desc "Local task tracker for agent workflows"
  homepage "https://github.com/rpcarvs/faz"
  license "MIT"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.16.0/faz_0.16.0_darwin_arm64.tar.gz"
      sha256 "f0cf4d9f4893df3aeca5cddb8941d0faf0499e36248e6853f1d021a4944016ad"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.16.0/faz_0.16.0_darwin_amd64.tar.gz"
      sha256 "efdae39338958919304033953fc317fc8c4338def42b079984cced16aac77fe6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.16.0/faz_0.16.0_linux_arm64.tar.gz"
      sha256 "235c13e5d0425fbe1d121682795c664626ea672701d0ab978a63318a42b350de"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.16.0/faz_0.16.0_linux_amd64.tar.gz"
      sha256 "e7544d8cb4653d18259eec852e05656c58f5607c536c86e6b776711146454972"
    end
  end

  def install
    bin.install "faz"
  end

  test do
    system "#{bin}/faz", "-v"
  end
end
