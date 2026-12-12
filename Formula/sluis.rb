# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.69.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.69.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.69.0/sluis-v0.69.0-aarch64-apple-darwin.tar.gz"
      sha256 "43f2dc9b24839bc3d1954fb7ef96ffd155401a9c1c97227e423a0854aed1da04"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.69.0/sluis-v0.69.0-x86_64-apple-darwin.tar.gz"
      sha256 "c3b5b2b116a6e270d9e470c1b710d31ba271ec62517ee29daf8d31e920102195"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.69.0/sluis-v0.69.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a773929b128e62bf96ea6d2dcbfa5244bd02d4a31008c5db08aed38f6ae6527e"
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
