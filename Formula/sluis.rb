# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.66.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.66.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.66.0/sluis-v0.66.0-aarch64-apple-darwin.tar.gz"
      sha256 "0867932e31571e067a31fd3b095a0977096a821eded3000398af5bcf57c088a1"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.0/sluis-v0.66.0-x86_64-apple-darwin.tar.gz"
      sha256 "88542557c1f828ddee6e959c1a78b0fc607a58e1c2d499145b18bfdf77c3e85f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.0/sluis-v0.66.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03b5189c7fbb0e8d6074662af02d053a61af19cb0ca3680eb72df2f08c769d96"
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
