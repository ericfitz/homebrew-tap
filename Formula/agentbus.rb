# Formula for agentbus — installs a prebuilt binary: a signed, notarized
# universal binary on macOS, a static binary on Linux (amd64 and arm64).
# Rendered from release/agentbus.rb.tmpl by release/release.sh; do not edit
# the copy in the tap by hand.
#
# The host checks below are the layout Homebrew accepts for third-party taps
# that ship platform-specific URLs: `url`/`sha256` are not allowed inside
# `on_macos`/`on_linux` blocks (FormulaAudit/ComponentsOrder), and the
# OnSystemConditionals cop exempts non-core taps from the on_* rewrite.
class Agentbus < Formula
  desc "Local message bus and shared memory for coding agents"
  homepage "https://github.com/ericfitz/agentbus"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/ericfitz/agentbus/releases/download/v1.21.0/agentbus-v1.21.0-macos-universal.tar.gz"
    sha256 "6a7e9158f8911270162bbe64fdc7eda9584cba0f5f6ae38396d4309340b00ad6"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/ericfitz/agentbus/releases/download/v1.21.0/agentbus-v1.21.0-linux-amd64.tar.gz"
    sha256 "f7cd17e9d990488cd4b812acac3d42c1f678c13957e3cb66a1ce62d1a75adacb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ericfitz/agentbus/releases/download/v1.21.0/agentbus-v1.21.0-linux-arm64.tar.gz"
    sha256 "9438e89eec52af788aba0ad708a372b48e9210527c7fc71aaf3d4e9bbbfa5ed6"
  end

  def install
    bin.install "agentbus"
  end

  def caveats
    <<~EOS
      Register agentbus with your coding harnesses once per machine:
        agentbus install
      Then run `agentbus config` inside each repository.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbus version").strip
  end
end
