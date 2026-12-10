# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.67.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.67.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.67.0/sluis-v0.67.0-aarch64-apple-darwin.tar.gz"
      sha256 "4aecd7bc063dc8bc47d86f34383b7ef8da7482cf50971bc7a4108d3d56301944"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.67.0/sluis-v0.67.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca8869ea3bd36c1e9ad157fde4e1973fd5b0731b8af73469c8e2af8cd1514362"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.67.0/sluis-v0.67.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52b6140fb4460c4234f1a166e53775c03cd718b96f623e555a57f27b34b81129"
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
