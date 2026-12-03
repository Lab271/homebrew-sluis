# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.54.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.54.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.54.1/sluis-v0.54.1-aarch64-apple-darwin.tar.gz"
      sha256 "fd135afe29c5f7ce0ef6558b7a21c50a3021f53f63fad9606ff33d4a0d2f3549"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.54.1/sluis-v0.54.1-x86_64-apple-darwin.tar.gz"
      sha256 "5dd64b483ea3bb65f46bee77511daa5f181e5b518c731b202d780ef7224bd533"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.54.1/sluis-v0.54.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e47e65fdb6d1d438acebdb573f08561cbe8ff9cdd8de78b692ee3cb071fab48a"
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
