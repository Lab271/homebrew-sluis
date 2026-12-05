# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.59.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.59.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.59.0/sluis-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "4e94eb259f645d2c9a0365a7ed960521c0e4261287a67a19f94ee753cbea340b"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.59.0/sluis-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "2009f6492950913dab620cd36fdb90abb17da0ffa4af5c30bf92f4c27abe1fcf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.59.0/sluis-v0.59.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8ee99a775166b96ceb83991b9bffa4c540d619dd3fb944acd9f70976f26aedf"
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
