class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.34.0/housegate-v0.34.0-darwin-arm64"
    sha256 "603061bdefc900744046235b983397f008dabfdb13342a7e49108c59d368c393"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.34.0/housegate-v0.34.0-linux-amd64"
    sha256 "615986c44c864774b0debb38014e06de957f70425a5b75ecd672354f3e1f9bdf"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.34.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.34.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.34.0", shell_output("#{bin}/housegate --version")
  end
end
