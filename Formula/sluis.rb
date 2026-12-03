# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.54.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.54.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.54.0/sluis-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "eabc822ec69c764a7f2cf5d97cdfb1fab8659f70c8c98b61b0abd610f08455b8"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.54.0/sluis-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d5e64d49e2987dcf038368b2c524613ccc377c9725f5cc9eda3655e663a3c17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.54.0/sluis-v0.54.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e835f8be81d7b0000891cf18f2c37e4a3f96dfb03076c44f4c22e5632488e0b"
    end
  end

  conflicts_with "sluis-source", because: "both install the sluis binary"

  def install
    bin.install "sluis", "sluis-menubar"
  end

  def caveats
    <<~EOS
      Enroll once:           sluis login --code 'sluis-invite:...'
      Menu bar icon (macOS): sluis-menubar install
    EOS
  end

  # `brew services start sluis` runs the per-user proxy. Enroll first with
  # `sluis login --code 'sluis-invite:...'`, then `sluis setup`.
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
