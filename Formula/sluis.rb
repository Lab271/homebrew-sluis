# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.65.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.65.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.65.2/sluis-v0.65.2-aarch64-apple-darwin.tar.gz"
      sha256 "8272c2b05a3dc95aef838ff7b3b710e590e31b9478dee29796068e267145feee"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.2/sluis-v0.65.2-x86_64-apple-darwin.tar.gz"
      sha256 "8f80cd8e4172bde8ea459eb3eea5d5cf10351cc88d585001f2f3d0f701d47dfa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.65.2/sluis-v0.65.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f9b176750ff491679a4a4efc8085dcaef7720a50c3ce26f625541002d9004d3"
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
