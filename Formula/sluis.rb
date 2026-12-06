# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.63.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.63.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.63.0/sluis-v0.63.0-aarch64-apple-darwin.tar.gz"
      sha256 "2934bc4a74ba51912328e1450241e6731f3dc0a04dcbe61e37cba5311e0410fb"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.63.0/sluis-v0.63.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2fb23b44f0dd1bdc328723508909cc498d0c766af27e2fab640411c99bbd8e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.63.0/sluis-v0.63.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b99c062155439a14322b18ec31555af94799227a50fe1b8968f081eae5438c3e"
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
