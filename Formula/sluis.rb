# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.70.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.70.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.70.1/sluis-v0.70.1-aarch64-apple-darwin.tar.gz"
      sha256 "cc032f1587af50b361042bb6803a8941b34d3435f22459137ae77987f156a64d"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.1/sluis-v0.70.1-x86_64-apple-darwin.tar.gz"
      sha256 "303a5a5f6ffb2063e280f7cb41493357ff166a77255f7258e5864ba6feb922ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.1/sluis-v0.70.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c67a09e8b8f0a8804ab1cc3dd928f41a6dcaecc36438abe465405561bb56efe4"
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
