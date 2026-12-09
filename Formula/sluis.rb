# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.66.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.66.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.66.1/sluis-v0.66.1-aarch64-apple-darwin.tar.gz"
      sha256 "d07b40e2fd6099ecc6bfa7502c8268f2792579a373a38514037dc95d6fa8955d"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.1/sluis-v0.66.1-x86_64-apple-darwin.tar.gz"
      sha256 "3bb0a520f25fc4225cddc8a6fc9896a06ad61463a07a2d9ec82ba0fa2fa24271"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.1/sluis-v0.66.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "306e9601efc58d40ea2bfad04d824972affcd7ba41d5fa3d7cde9ab2613bca25"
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
