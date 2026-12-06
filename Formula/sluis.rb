# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.62.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.62.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.62.2/sluis-v0.62.2-aarch64-apple-darwin.tar.gz"
      sha256 "7508fa84ae96840286cec6383651b11ae388b4da0c087d15f81b77eb262ec1bc"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.2/sluis-v0.62.2-x86_64-apple-darwin.tar.gz"
      sha256 "c446a9e04c2a9873187be02e551523a4300fc329cc83f1b3c81496cdc3be112f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.62.2/sluis-v0.62.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0654f1075e63a16c17d22e3c14c51555206a268feebd131a7b111d6c4149744"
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
