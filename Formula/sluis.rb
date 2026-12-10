# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.66.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.66.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.66.2/sluis-v0.66.2-aarch64-apple-darwin.tar.gz"
      sha256 "b6d60a100e87ec41f799f33d87acb2a23c0021f9ef30d7aabfb0e349070c71f3"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.2/sluis-v0.66.2-x86_64-apple-darwin.tar.gz"
      sha256 "0730faab05cd91b4eb18f5c07add790caca835c8ca765482787bed19fbe5e4e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.66.2/sluis-v0.66.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c74ba0f7e48e4d86868699d6fbf859294888e023148471f0ec68811e0f0c0c2"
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
