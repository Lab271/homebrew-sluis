# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.62.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.62.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.62.0/sluis-v0.62.0-aarch64-apple-darwin.tar.gz"
      sha256 "94d29e7dd24df21627ba5cc67985ebc3d26647e8ec5e4a56a8a38a8210fcbff8"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.0/sluis-v0.62.0-x86_64-apple-darwin.tar.gz"
      sha256 "5f14f75f4e56e37e22dea9c8049c146bf2877a12d2f801f089c08ad383dc3e3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.0/sluis-v0.62.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bd8ceaffc05c28f7ec1d6d9ab6ec15a204e513201ae05b52337dab60373278c"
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
