# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.69.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.69.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.69.1/sluis-v0.69.1-aarch64-apple-darwin.tar.gz"
      sha256 "67134e81b136ad373947f0a0acc9871212ca8bcbaad98d576256c7bd7e7ee0c0"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.69.1/sluis-v0.69.1-x86_64-apple-darwin.tar.gz"
      sha256 "e90ad4399bc959d2b4e025c88547a35e2410f90bb6207d9e6b659fa2aed08812"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.69.1/sluis-v0.69.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94cd15b82b9147bee683e78ca1e89e6077aa60c416b86cc6eef7193ac9291c67"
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
