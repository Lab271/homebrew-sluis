# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.58.3 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.58.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.58.3/sluis-v0.58.3-aarch64-apple-darwin.tar.gz"
      sha256 "7e80df8700f937e4ee5d61001dc4b09b1cb235218b658b5e186adfddaf142c57"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.3/sluis-v0.58.3-x86_64-apple-darwin.tar.gz"
      sha256 "2e77f747388791de7ecbe76e899e4e1c26a1e512bae2dd05c9ae92a34c9f9093"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.3/sluis-v0.58.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fd848a946b7d1e468ac98c3925e2c5e25283c33f5a50e87ed277ed2d3d1e103"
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
