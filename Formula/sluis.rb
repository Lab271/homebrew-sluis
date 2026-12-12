# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.70.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.70.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.70.0/sluis-v0.70.0-aarch64-apple-darwin.tar.gz"
      sha256 "2efda1ff65bbb237d31eab2b2bd0daf757add2c8f0397084fa9c7b40ba1cdeac"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.0/sluis-v0.70.0-x86_64-apple-darwin.tar.gz"
      sha256 "cfb9dbe719a7be230d548059f33726b877d4f9d1d7933a71840257814e2739c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.0/sluis-v0.70.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15e715edb619da819bc00ee953ef101b44e49f56666ef227494ebe4863f27443"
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
