# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.68.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.68.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.68.1/sluis-v0.68.1-aarch64-apple-darwin.tar.gz"
      sha256 "4c204500d479f6f87a9a97f2da7a9cfd302a7b499a64de37865322ce1e7107a3"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.1/sluis-v0.68.1-x86_64-apple-darwin.tar.gz"
      sha256 "84fed6f2b20055432aafe11e623693dc5c9febec36a442a146e60cb5efdf570c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.68.1/sluis-v0.68.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51cdbe24af9ac4e6a8f160777e48db913e40a9b31e39f4a8483c963f8e12ef48"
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
