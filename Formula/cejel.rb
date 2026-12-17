class Cejel < Formula
  desc "Offline engineering-trust certificate for codebases"
  homepage "https://cejel.dev"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.0/cejel-Darwin-arm64",
          using: :nounzip
      sha256 "6799292d4efe00b64fef4e239f54cb0a6abb534d408d40dd8dc6c1b9081e1840"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.0/cejel-Darwin-x86_64",
          using: :nounzip
      sha256 "a89a1b24df6b60d2cd9fcdbe820859e298a939bdbbe4762e5c8ba5a71bc03153"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.0/cejel-Linux-aarch64",
          using: :nounzip
      sha256 "2c45f837d846d3b1d0b459c7063b9301e73688613cb585ca3902bc9ab02e0820"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.0/cejel-Linux-x86_64",
          using: :nounzip
      sha256 "1ec36a3a96ba83bf26a89d00245b0e9a73779d71906ec89cef830d873b3404ca"
    end
  end

  def install
    binary = Dir["cejel-*"].first
    odie "Cejel binary is missing from the release artifact" unless binary

    bin.install binary => "cejel"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cejel --version").strip
    assert_match "trust certificate", shell_output("#{bin}/cejel --help")
  end
end
