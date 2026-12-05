# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.57.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.57.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.57.0/sluis-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "faa0e20c5db4c43a67b522a656a4f012d0d330d5bd60d34d908544496c8532ca"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.57.0/sluis-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "49349a8893f457f91b9c884296f2368e3c210ba11ccd1eb738e0ebc0f57f9588"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.57.0/sluis-v0.57.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c46e212c5425e08147892714c7ccdf6bfd44afb3fda38dcf6a5ca1fc51e4260b"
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
