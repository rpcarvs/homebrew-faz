class Faz < Formula
  desc "Local task tracker for agent workflows"
  homepage "https://github.com/rpcarvs/faz"
  license "MIT"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.17.0/faz_0.17.0_darwin_arm64.tar.gz"
      sha256 "e38eff85a9e3678a0aeedcab01f5bc617b4172b4ee17fda89016550cc4f93193"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.17.0/faz_0.17.0_darwin_amd64.tar.gz"
      sha256 "2e251af87e77dda4d05d2aa39c87f099f82ade0a40028fbb59d217ac4954a365"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.17.0/faz_0.17.0_linux_arm64.tar.gz"
      sha256 "b17f9042c52b165a1c0f79539aa6aa037f3592ebdf00368e8d9654c3040c156a"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.17.0/faz_0.17.0_linux_amd64.tar.gz"
      sha256 "964fa95a7cf384a31a712359da55eeb2739008dcbd9599062065777d257641a9"
    end
  end

  def install
    bin.install "faz"
  end

  test do
    system "#{bin}/faz", "-v"
  end
end
