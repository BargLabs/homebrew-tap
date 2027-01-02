class Cejel < Formula
  desc "Offline engineering-trust certificate for codebases"
  homepage "https://cejel.dev"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.2/cejel-Darwin-arm64",
          using: :nounzip
      sha256 "53a804db29e207c64e953851153e453b4817868f58b10d0e2ee7ed5689044b29"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.2/cejel-Darwin-x86_64",
          using: :nounzip
      sha256 "1807ec8029d6a372dd9c2f3d55cfedffc1efc0f814b61c004022a0f945afdcb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.2/cejel-Linux-aarch64",
          using: :nounzip
      sha256 "aaf063bc66f38a90262f112550622ed08fceef5c537a28e7458912b14592016e"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.2/cejel-Linux-x86_64",
          using: :nounzip
      sha256 "94ce135559558380ffab67114e51f5926a4ebb2b6572d9de1c922fab111db203"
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
