# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.2/sluis-v0.68.2-aarch64-apple-darwin.tar.gz"
      sha256 "8ae237d0f0ec69e4b7e52dd1e7ba7811b7e5becd83992ff9be0a31b7220efca7"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.2/sluis-v0.68.2-x86_64-apple-darwin.tar.gz"
      sha256 "5ed90a8dbfb2d26c033c1df6b69aff7a5c036d86cf795eb0e3ce08cb1934e388"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.2/sluis-v0.68.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df2e663788d138947b911fcda2aba00563d36de66c659d47af9168617da227de"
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
