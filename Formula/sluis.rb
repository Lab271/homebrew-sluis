# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.59.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.59.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.59.1/sluis-v0.59.1-aarch64-apple-darwin.tar.gz"
      sha256 "93865248a2e903b858652902d6c54ff8ae331429b1df154117d719420181a6e5"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.59.1/sluis-v0.59.1-x86_64-apple-darwin.tar.gz"
      sha256 "12cf6fe911b50fbc52e44b18cc5b361a693a26c3c4b79428003c77d8759726e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.59.1/sluis-v0.59.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a7cc7b4c5506d73b9cf7f18021cd0c675428c02bb74dcbb2467d7c9ad2ee31d"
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
