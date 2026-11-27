class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.33.0/housegate-v0.33.0-darwin-arm64"
    sha256 "4cb575fcc5c1446271b736595dcfc013b90f99c4d32d438084fe454a945f69ff"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.33.0/housegate-v0.33.0-linux-amd64"
    sha256 "b0c11bd246ec0071f41d2690ea535f429fa1281e126569dd1846b13625467546"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.33.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.33.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.33.0", shell_output("#{bin}/housegate --version")
  end
end
