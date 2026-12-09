class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.37.0/housegate-v0.37.0-darwin-arm64"
    sha256 "8c081093fc754c616e4c90558fcd6b71b7c16cab1983d7ecc80ee15461abbea8"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.37.0/housegate-v0.37.0-linux-amd64"
    sha256 "a0df4b0dbb12aa08bb1705c04a2e4c23758e94b755bc95352e38361d012111e6"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.37.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.37.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.37.0", shell_output("#{bin}/housegate --version")
  end
end
