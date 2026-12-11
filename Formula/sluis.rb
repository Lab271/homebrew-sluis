# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.3 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.3/sluis-v0.68.3-aarch64-apple-darwin.tar.gz"
      sha256 "1929dab4d3f16b196c93bea796bc1c78687f5184e6885a70183d16346e432b0a"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.3/sluis-v0.68.3-x86_64-apple-darwin.tar.gz"
      sha256 "69928efe29c501942a56be6d68c2889216e355ddf5010bc433acd509147a864f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.3/sluis-v0.68.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71fd5c6affbb87f803df8dadb04722caa40549495c5bae6121724a94993824c4"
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
