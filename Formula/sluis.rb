# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.70.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.70.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.70.2/sluis-v0.70.2-aarch64-apple-darwin.tar.gz"
      sha256 "3fc37c638d2aba7ecbca1f8353fdbe40aa18d5ac3af377c68a50a10723a0b532"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.2/sluis-v0.70.2-x86_64-apple-darwin.tar.gz"
      sha256 "427928d0732b66575969543a3d85b3d361b35cc7d4dd074956d37707a5427813"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.2/sluis-v0.70.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3f37583bec4a5e152380cb5ad015321aa1ceddf2301e63a55c4124f2a8f44fd"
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
