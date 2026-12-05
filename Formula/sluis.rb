# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.58.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.58.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.58.1/sluis-v0.58.1-aarch64-apple-darwin.tar.gz"
      sha256 "039941a1f3afe3428c2607e51241cb605fc2148bdb552b55a53c54d4a737e1c6"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.1/sluis-v0.58.1-x86_64-apple-darwin.tar.gz"
      sha256 "2d328331c9d3ba4fedfe842c7bf0b50aa3f37a0f5b126313c134d1dab5bb40ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.1/sluis-v0.58.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52578c151dfa58b7681039dad26661888865513704a8f847e2df581780a3dd44"
    end
  end

  conflicts_with "sluis-source", because: "both install the sluis binary"

  def install
    bin.install "sluis"
    bin.install "sluis-bar" if OS.mac?
  end

  def caveats
    <<~EOS
      Enroll once:                  sluis login --code 'sluis-invite:...'
      macOS, service and menu bar:  sluis-bar install (runs sluis setup too)
      Linux, point the tools at it: sluis setup
    EOS
  end

  # Linux: `brew services start sluis` runs the per-user proxy. Enroll first
  # with `sluis login --code 'sluis-invite:...'`, then `sluis setup`. On macOS,
  # `sluis-bar install` runs the proxy as its own launchd agent, and stops this
  # brew service if it finds one.
  service do
    run [opt_bin/"sluis", "proxy"]
    keep_alive true
    log_path var/"log/sluis-proxy.log"
    error_log_path var/"log/sluis-proxy.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sluis version")
  end
end
