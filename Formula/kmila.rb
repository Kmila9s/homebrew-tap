# Written by Kmila's release pipeline (Kmila9s/Kmila, ci/channels/render.py) from the GPG-signed SHA256SUMS of
# release v3.4.1. Do not edit by hand: the next release overwrites it.
class Kmila < Formula
  desc "Simulate, check and synthesize VHDL designs from the terminal"
  homepage "https://kmila.com.mx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.1/kmila-cli-v3.4.1-osx-arm64.tar.gz"
      sha256 "14d6cd4dfced1be34655d9cbbb0725e6f2cde74d98c3a9a999f2172f2c05c297"
    end
    on_intel do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.1/kmila-cli-v3.4.1-osx-x64.tar.gz"
      sha256 "fba162a6f684b49ce5abe7f6b8fc093885668cb403404c975ed2795b454a5c25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.1/kmila-cli-v3.4.1-linux-arm64.tar.gz"
      sha256 "31d5980ec67a58b8e3887c874e14e3cafbc6afe2beacb8166b953ec2b4e47495"
    end
    on_intel do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.1/kmila-cli-v3.4.1-linux-x64.tar.gz"
      sha256 "c8c9bb425c581aa6ca61a39d5c8424afb6b2596d3131c5588eec5f3e6f66069b"
    end
  end

  def install
    # Self-contained single-file binary plus the device, dictionary and practice files it reads beside itself.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"kmila"
  end

  test do
    assert_equal "kmila #{version}", shell_output("#{bin}/kmila --version").strip
    (testpath/"and2.vhd").write <<~VHDL
      library ieee; use ieee.std_logic_1164.all;
      entity and2 is port (a, b : in std_logic; y : out std_logic); end entity;
      architecture rtl of and2 is begin y <= a and b; end architecture;
    VHDL
    system bin/"kmila", "check", testpath/"and2.vhd"
  end
end
