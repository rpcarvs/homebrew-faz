class Faz < Formula
  desc "Local task tracker for agent workflows"
  homepage "https://github.com/rpcarvs/faz"
  license "MIT"
  version "0.14.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.14.0/faz_0.14.0_darwin_arm64.tar.gz"
      sha256 "c1beff80d3848f5cf0857bdf7d21ca390fee191992093e4d57c7140c66eaebd8"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.14.0/faz_0.14.0_darwin_amd64.tar.gz"
      sha256 "837905d479b9b2338237a016f4cb45f12df1a5fa72c8124dd7be87e1e051fef9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rpcarvs/faz/releases/download/v0.14.0/faz_0.14.0_linux_arm64.tar.gz"
      sha256 "9477ef936edfb2267202a43f36e34bf5bebfe82b16ba2f75bae0fc54de491ea4"
    else
      url "https://github.com/rpcarvs/faz/releases/download/v0.14.0/faz_0.14.0_linux_amd64.tar.gz"
      sha256 "e46654044ce4aa950bbe35fef6976870f750b2532365d368697ef04e5309321b"
    end
  end

  def install
    bin.install "faz"
  end

  test do
    system "#{bin}/faz", "-v"
  end
end
