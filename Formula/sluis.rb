# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.73.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.73.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.73.1/sluis-v0.73.1-aarch64-apple-darwin.tar.gz"
      sha256 "05c8dd46dfcdc404a39b80db478ca0e875d39590954e2e96291490159fc1d120"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.73.1/sluis-v0.73.1-x86_64-apple-darwin.tar.gz"
      sha256 "7302224c832bb23e50b9066be5d395e8567693d50760a3946412271223b60b0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.73.1/sluis-v0.73.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4d27800006b978e9c67f47624d92b4c9e090c2e0371acc2246e2fb0906d222a"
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
