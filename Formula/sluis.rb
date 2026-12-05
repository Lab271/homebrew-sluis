# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.61.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.61.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.61.0/sluis-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "421358ca051a56e9c9ce04a4a863d063c51cac6aabff8fe704c54c418cb1a35d"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.61.0/sluis-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "6a4e4bb3ffa1a028603f6e5719c6e9daa99cecbb2b237d17781daac3172991c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.61.0/sluis-v0.61.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f0aa9d4435c0178d41eb56eb31c05537dc4493d58483f03a732ed6c5054fc17"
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
