class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.45.0/housegate-v0.45.0-darwin-arm64"
    sha256 "ad83266668f270214cfdb2e5ae767cbb1e7e04c98cd7f1678c69e367fdbab763"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.45.0/housegate-v0.45.0-linux-amd64"
    sha256 "f95a21edea89b4c9f4d9f701500cadd5d7234335fb1f460ec32fb83d280854b1"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.45.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.45.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.45.0", shell_output("#{bin}/housegate --version")
  end
end
