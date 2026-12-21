class Housegate < Formula
  desc "ClickHouse native TCP proxy"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/housegate/housegate/releases/download/v0.42.0/housegate-v0.42.0-darwin-arm64"
    sha256 "f0030d9a8f1d5b0409e0dcdcd3aa6043273094e98c29b3b20585b6c558ac6a68"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/housegate/housegate/releases/download/v0.42.0/housegate-v0.42.0-linux-amd64"
    sha256 "aaebecf761ff1db4f9458f3eaaa407495d306ffea822bb4bc1de420ccc774e49"
  end

  def install
    if OS.mac?
      bin.install "housegate-v0.42.0-darwin-arm64" => "housegate"
    else
      bin.install "housegate-v0.42.0-linux-amd64" => "housegate"
    end
  end

  test do
    assert_match "housegate v0.42.0", shell_output("#{bin}/housegate --version")
  end
end
