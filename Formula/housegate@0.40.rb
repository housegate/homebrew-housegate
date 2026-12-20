class HousegateAT040 < Formula
  desc "ClickHouse native TCP proxy, last release with the storage-integrity module"
  homepage "https://github.com/housegate/housegate"
  license "Apache-2.0"

  livecheck do
    skip "Pinned to v0.40.0, the last release with the storage-integrity module"
  end

  # A reason of its own, not :versioned_formula: Homebrew links a versioned
  # keg by default when the formula housegate is not installed, and that link
  # would then stop `brew install housegate` at bin/housegate.
  keg_only "it is v0.40.0 next to the formula housegate, which has the current release"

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

  def caveats
    <<~EOS
      housegate v0.40.0 is the last release that contains the storage-integrity
      module and the presets of the Sentio Network. Later releases of housegate
      are the base proxy; the module is part of the Sentio distribution,
      sentio-housegate (https://github.com/sentioxyz/sentio-network).
    EOS
  end

  test do
    assert_match "housegate v0.40.0", shell_output("#{bin}/housegate --version")
  end
end
