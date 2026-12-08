class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.36.0/housegate-v0.36.0-darwin-arm64"
    sha256 "c120fec865e4802a810c4d88243127423d3e39a8eb36154075e8bd1c3ccb053a"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.36.0/housegate-v0.36.0-linux-amd64"
    sha256 "ff0ab7fe6cec11af05040d774f0e8879c7a43275a8a0ad177be7ac2676c6c2c1"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.36.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.36.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.36.0", shell_output("#{bin}/housegate --version")
  end
end
