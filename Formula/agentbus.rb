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
    url "https://github.com/ericfitz/agentbus/releases/download/v1.23.1/agentbus-v1.23.1-macos-universal.tar.gz"
    sha256 "5eb7a4c25ee408396e4989a6711c1cdff25f8c0b183ccab91a5e6a99cee05aea"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/ericfitz/agentbus/releases/download/v1.23.1/agentbus-v1.23.1-linux-amd64.tar.gz"
    sha256 "891ad1df7c3424bc16dd790bc02ecf4245168b6c3c83c87ad12b25d64713faca"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/ericfitz/agentbus/releases/download/v1.23.1/agentbus-v1.23.1-linux-arm64.tar.gz"
    sha256 "40e6ae43188d994bb66d7a1c1b312bf3afc2cd506a69a77500e1f19c8306eb55"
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
