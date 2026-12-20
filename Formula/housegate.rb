class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.41.0/housegate-v0.41.0-darwin-arm64"
    sha256 "8e42512662bb7e1a9c64084fe4c3c6172c1d853ca8827d549a17b3c8ab6df743"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.41.0/housegate-v0.41.0-linux-amd64"
    sha256 "8d93d900ef2525fa9052150ea451e948502aa460bfd045a84ebd0e5011dbe6d6"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.41.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.41.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.41.0", shell_output("#{bin}/housegate --version")
  end
end
