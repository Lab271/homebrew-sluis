# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.56.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.56.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.56.0/sluis-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "e2045f780bf48e8b4671a7e1346b717d138e443e9d9b03fc2a6c503bd64381a7"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.56.0/sluis-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "d8334139c197bd923c7936a5e8e80a569e622f0d3cd6582f1b1f74db82ae5030"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.56.0/sluis-v0.56.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad3a769f5abb1f86e8e37fe2839ea6f96255fc7ab8c361457694dbe903f9796d"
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
