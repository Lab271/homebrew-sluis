# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.72.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.72.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.72.0/sluis-v0.72.0-aarch64-apple-darwin.tar.gz"
      sha256 "17126c1038208f25252162310889a1a451cf6621eb6eb9a81e7de21961df516e"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.72.0/sluis-v0.72.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a8bc5bddd092fab960dc6ff9c8c7c051e5a4570bf375ff77454390a1a240836"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.72.0/sluis-v0.72.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe121569e1a9f29e856ae9f95b5ea1432feee809cf9bd90ed962c4282f0c7ea6"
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
