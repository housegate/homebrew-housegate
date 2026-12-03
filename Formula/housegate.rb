class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.35.0/housegate-v0.35.0-darwin-arm64"
    sha256 "98d4ae83acd4528ec48d4979dd3c6e155f9b85444a64f2b26738558b341416cb"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.35.0/housegate-v0.35.0-linux-amd64"
    sha256 "57838cda462230fe43c5c1bed6578d1fba7d4431f2ab1d4f6ac0954aad7ff93f"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.35.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.35.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.35.0", shell_output("#{bin}/housegate --version")
  end
end
