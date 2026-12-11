# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.4 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.4/sluis-v0.68.4-aarch64-apple-darwin.tar.gz"
      sha256 "97d76ac954d75457504acbcc7bb98d63f8beb3c30a929d49eca1d1052f014d72"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.4/sluis-v0.68.4-x86_64-apple-darwin.tar.gz"
      sha256 "efe8989f40279d293677b3f1747b5962766fecf73b974e970487360ae4ad76f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.4/sluis-v0.68.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b68105ee5deb039de5fec68eb4907e39d10e66258bcf13970120286598aedc1"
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
