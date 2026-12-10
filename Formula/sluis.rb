# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.0/sluis-v0.68.0-aarch64-apple-darwin.tar.gz"
      sha256 "fba554d48977f59ea6f635d28695b19c81ff4fb350c6d22518f9b89e0937980a"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.0/sluis-v0.68.0-x86_64-apple-darwin.tar.gz"
      sha256 "18f8e2c92a995d120681bab9a69fd6bdfb71b30352925c53e4385b6949965f8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.0/sluis-v0.68.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd1cd07aec34ba92ead84f908b086f2dbb5cf367975c69e34be59b9cfc52cae5"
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
