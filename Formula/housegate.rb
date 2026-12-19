class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.40.0/housegate-v0.40.0-darwin-arm64"
    sha256 "b455554ebdd1c9823c56630df25a46b4cbe6267b68159f26c706f9d1c797ad32"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.40.0/housegate-v0.40.0-linux-amd64"
    sha256 "84be672a82ae9facaa4265763c4b52f0a8bed0763778c44815da9e0cc8906d46"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.40.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.40.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.40.0", shell_output("#{bin}/housegate --version")
  end
end
