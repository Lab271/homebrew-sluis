# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.5 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.5/sluis-v0.68.5-aarch64-apple-darwin.tar.gz"
      sha256 "109c13cef42e6917298a94b9123bb8428c8bda2fcd6e408a54367e311d438d6d"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.5/sluis-v0.68.5-x86_64-apple-darwin.tar.gz"
      sha256 "3439d26a451f0a6eed7ba4a1948503bf35f9511b387736ef1d27740d7091333e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.5/sluis-v0.68.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "586ff2907af542cd1a96ce9633798fda216847ee7042100b22fc0b82856b9f2c"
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
