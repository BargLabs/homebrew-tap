class Cejel < Formula
  desc "Offline engineering-trust certificate for codebases"
  homepage "https://cejel.dev"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.1/cejel-Darwin-arm64",
          using: :nounzip
      sha256 "90abab7ee3baa7369531659c6eef914ad24dacab123d7f77c58ca44f1f16dbe0"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.1/cejel-Darwin-x86_64",
          using: :nounzip
      sha256 "07f0134bac6b87726cf40aeb1589db5cb026b9e244846b2c82970563a604eed4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.1/cejel-Linux-aarch64",
          using: :nounzip
      sha256 "a72fd3a1ffc678c0931e45f8298ca2eb53095eaa14c96f6851ff05d8bac4622d"
    else
      url "https://github.com/BargLabs/cejel/releases/download/v0.7.1/cejel-Linux-x86_64",
          using: :nounzip
      sha256 "437ae35976fcc9d77e6fa1994b6e17fca4a191c585154f75ae10ea1e261b2d65"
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
