# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.64.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.64.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.64.1/sluis-v0.64.1-aarch64-apple-darwin.tar.gz"
      sha256 "7ea27f4e5c1520f1f267f5785e454df26faf600ef5257463282ffe03ca2e7929"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.64.1/sluis-v0.64.1-x86_64-apple-darwin.tar.gz"
      sha256 "d3990ec763cac73d1c207430d0d9f49780a2d426fcc4cfadb2804433797a0ea7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.64.1/sluis-v0.64.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba5302df34c2dde95e0bd840c7b3a2dd47d97e06da33dfa0744c4048f76c25b5"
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
