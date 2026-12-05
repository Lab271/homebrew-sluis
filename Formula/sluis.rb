# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.58.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.58.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.58.0/sluis-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce14da76af026d6d030a2da3cd83e7e593176b479595f3e5bddd9534bb10b0df"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.0/sluis-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "64ec25605c521ceae67a001084034a5afd19691a8e0f196cf3a8c6d1fb33f291"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.0/sluis-v0.58.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78d511addf08e04a8beb97d9302cbef9f32aba690e99a27996c9935556dc07dc"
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
