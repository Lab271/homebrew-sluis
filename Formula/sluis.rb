# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.65.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.65.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.65.1/sluis-v0.65.1-aarch64-apple-darwin.tar.gz"
      sha256 "5f3693a14052b5e7223da3aec3c26b1e93d5f18c47db20d98a0444b881c9edc0"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.1/sluis-v0.65.1-x86_64-apple-darwin.tar.gz"
      sha256 "f98dae14a9a959ce3f48bbdc566107cc42f528ce52836c8327a41ad7815bd33a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.1/sluis-v0.65.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "594b86ba3901c20050d91e96c7b75c77df307a82cce959bb40a3292136fd18f8"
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
