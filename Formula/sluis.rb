# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.62.3 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.62.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.62.3/sluis-v0.62.3-aarch64-apple-darwin.tar.gz"
      sha256 "07b56e2979e2953dbab9f2d4d7628a863a8716fe3dbaa3caf691ea0197808f9a"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.3/sluis-v0.62.3-x86_64-apple-darwin.tar.gz"
      sha256 "91fe85411bfabdcfdd1f86d2a73de71ba4872829ed9d54cc3f970fbe7f609f04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.3/sluis-v0.62.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecfa3d5c3fb4d189cba815df1f1b7eed5c2c86da0c6c0a68ec05dcd04c90daff"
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
