# Written by Kmila's release pipeline (Kmila9s/Kmila, ci/channels/render.py) from the GPG-signed SHA256SUMS of
# release v3.4.0. Do not edit by hand: the next release overwrites it.
class Kmila < Formula
  desc "Simulate, check and synthesize VHDL designs from the terminal"
  homepage "https://kmila.com.mx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.0/kmila-cli-v3.4.0-osx-arm64.tar.gz"
      sha256 "73b8095652f92ea17646194f3f9c83e3899c64f343c1d6d847ccc7b771c03502"
    end
    on_intel do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.0/kmila-cli-v3.4.0-osx-x64.tar.gz"
      sha256 "28529f2c05f3a4b85d6d7979e86667850fd67889000c345c19d0e2a59649b6b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.0/kmila-cli-v3.4.0-linux-arm64.tar.gz"
      sha256 "7ccf004be9f3c108ff8b74873714780796cc410138d372a30345d1c14af61e7c"
    end
    on_intel do
      url "https://github.com/Kmila9s/Kmila/releases/download/v3.4.0/kmila-cli-v3.4.0-linux-x64.tar.gz"
      sha256 "b35f508e6e3e135596bfdcdb71f6d733dc06c4e433157d4ed0bc860d58be2a4d"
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
