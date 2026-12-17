# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.73.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.73.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.73.0/sluis-v0.73.0-aarch64-apple-darwin.tar.gz"
      sha256 "9bebde6109f4ad33f328588a737ae7525675cbefa0bcc279e76f8734d4f72c51"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.73.0/sluis-v0.73.0-x86_64-apple-darwin.tar.gz"
      sha256 "2dbee49aac7eb7899f997d004e5e7d2c722549b20f355755be20ed8149964e0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.73.0/sluis-v0.73.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11c374e1fcfabc27e3e57e5922a982d54172fb56a3cd0ae71500fa24079cacaf"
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
