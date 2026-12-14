# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.70.3 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.70.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.70.3/sluis-v0.70.3-aarch64-apple-darwin.tar.gz"
      sha256 "ff1fb13a61687b23decb3e32fc1d70292c54bfa7e3e8302b051eabdda89dc23f"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.3/sluis-v0.70.3-x86_64-apple-darwin.tar.gz"
      sha256 "5b8d92746633c5ea3b9f79071cd4f3421210295b53e26e4d58a57a137c0e233f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.70.3/sluis-v0.70.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ee027607a3658800e12275f6b781399d9232fb31ca21ccf543adbaa8abb70c2"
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
