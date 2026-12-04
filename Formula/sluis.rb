# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.55.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.55.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.55.0/sluis-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f61ee3cefbd1e0c7072f203d1ca86687eaaf6542f0946f4712b5814f5314cab"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.55.0/sluis-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "2aefa9be998b58483e5a16f6f18f6fcfc730620a61c4307b80917d6049e8afcc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.55.0/sluis-v0.55.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d452597211d279114dd31d9c6b3dae2f3a94355f6cb8118f84b28d2559ccfa82"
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
