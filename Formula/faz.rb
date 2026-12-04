class Faz < Formula
  desc "Local task tracker for agent workflows"
  homepage "https://github.com/rpcarvs/faz"
  license "MIT"
  version "0.15.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.15.0/faz_0.15.0_darwin_arm64.tar.gz"
      sha256 "314e2aa2f16c67e402af8378b56dd828f98bc76d1205353f474a51c77ab0e183"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.15.0/faz_0.15.0_darwin_amd64.tar.gz"
      sha256 "aeda91b83aa8ebe425b7757ca7475dacf93eb8df1eb97d261f06b510aafea6f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.15.0/faz_0.15.0_linux_arm64.tar.gz"
      sha256 "1d18acaf22292721fdb0488ba3b10db56604cbc4f64f7baf17a9ccc421643880"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.15.0/faz_0.15.0_linux_amd64.tar.gz"
      sha256 "f3b72bb3da84af2a84295af5a7cb4eecaf2c1a357d6b9ff29a2352f4bc4168e6"
    end
  end

  def install
    bin.install "faz"
  end

  test do
    system "#{bin}/faz", "-v"
  end
end
