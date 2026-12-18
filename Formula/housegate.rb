class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.39.0/housegate-v0.39.0-darwin-arm64"
    sha256 "8fa7aadf7b864e2b466d613db17b761fed198191274ffacc6076927628135749"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.39.0/housegate-v0.39.0-linux-amd64"
    sha256 "eac312c5b5db3e6a46493542c8085120d3ec0bc6823a7d088ee3134b2e5e3f7e"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.39.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.39.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.39.0", shell_output("#{bin}/housegate --version")
  end
end
