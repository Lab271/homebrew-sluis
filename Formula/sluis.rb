# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.62.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.62.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.62.1/sluis-v0.62.1-aarch64-apple-darwin.tar.gz"
      sha256 "19dedbdde063ad040ae1816c5c7e35a23c39a6d989918b3f7c0fab6215f8fbbc"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.1/sluis-v0.62.1-x86_64-apple-darwin.tar.gz"
      sha256 "ff69a435df0f88220f066ee005fb125f126a28a6239946e375d25a2785aa53cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.1/sluis-v0.62.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2c218e2d416240f64443b54494e62d1a2f18fc89a1390be11991c68185795ef"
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
