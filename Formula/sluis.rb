# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.64.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.64.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.64.0/sluis-v0.64.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4e7d8886842d7a652b5ee38e527efd8c2e49b2c12295def0d72000687ca014f"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.64.0/sluis-v0.64.0-x86_64-apple-darwin.tar.gz"
      sha256 "65e68bbd02a1189b20a755ac9686cf8d9ed63674d7012fca9783bcfa0fa09ef6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.64.0/sluis-v0.64.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb44b8a12609df05cb71b59712ad8a75cd63e67a281b44f073f53bd459cdfb3b"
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
