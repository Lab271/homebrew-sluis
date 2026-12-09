# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.65.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.65.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.65.0/sluis-v0.65.0-aarch64-apple-darwin.tar.gz"
      sha256 "7f3f92ae67ebaec8e2ca8a4c39fcab1ca0f44e490044ba091ca31643c2864f97"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.0/sluis-v0.65.0-x86_64-apple-darwin.tar.gz"
      sha256 "a753be04b5939e98d8a0a8b64dff4c476652f3fd47c73e60939853f1c36e7438"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.0/sluis-v0.65.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2043070e682f1755d2aba7bf4089b9ab70d50700129d315da8ecbce1d0f26243"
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
