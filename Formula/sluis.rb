# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.58.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.58.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.58.2/sluis-v0.58.2-aarch64-apple-darwin.tar.gz"
      sha256 "890c0e4ae5cf6eee7385496bbfb1c32048434055aa84ee9ac059f906b7223e82"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.2/sluis-v0.58.2-x86_64-apple-darwin.tar.gz"
      sha256 "9504f890ee0c10661fc1cc91222168927394a8bcee45d9c817fd42dfc96bfbaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.58.2/sluis-v0.58.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e43eb138a7083b7ccbe9a99ca4169c554da2f84b98ffca570066b8e9caae574"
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
