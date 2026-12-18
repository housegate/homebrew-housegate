class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.38.0/housegate-v0.38.0-darwin-arm64"
    sha256 "a8a01881d8bfa4bd17fb905e6ac754fea6d02cbe1a7a0b90810f707f6808f294"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.38.0/housegate-v0.38.0-linux-amd64"
    sha256 "087f464c5e3b933f2f582b09dcf2113a2040bf07ba2ced85282178d7102a5eef"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.38.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.38.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.38.0", shell_output("#{bin}/housegate --version")
  end
end
