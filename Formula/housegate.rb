class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.43.0/housegate-v0.43.0-darwin-arm64"
    sha256 "5e9b997b112f19004132ef27875cf59e51f6e8b0dc5a1babc43450515c323a35"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.43.0/housegate-v0.43.0-linux-amd64"
    sha256 "ee84db769d5baf28e2af60cab86dae10e0a964772883f829833bdf9984cdca33"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.43.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.43.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.43.0", shell_output("#{bin}/housegate --version")
  end
end
