class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.44.0/housegate-v0.44.0-darwin-arm64"
    sha256 "f25d5f8a9b99bd35caa91917b5dc4f4bfb6177d9f5a4431d27700de3f53c65a3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.44.0/housegate-v0.44.0-linux-amd64"
    sha256 "cf68d4565b2eb1da4cb6e914d396a5591437ab36ffe667a1197e7cdc9e4f9309"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.44.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.44.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.44.0", shell_output("#{bin}/housegate --version")
  end
end
