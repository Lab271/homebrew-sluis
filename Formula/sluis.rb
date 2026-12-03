# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.53.2 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.53.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.53.2/sluis-v0.53.2-aarch64-apple-darwin.tar.gz"
      sha256 "1b70528b8bc3ebad01d2f22a166dfc015d539973a84af024654cccd680f0fe98"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.2/sluis-v0.53.2-x86_64-apple-darwin.tar.gz"
      sha256 "1e78e6e835c47d01837a0578916a67acba7a83255cb5195ae97f6e3cee1a12ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.2/sluis-v0.53.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4711f82affb5d14ec0924b9642fe67d4f6d434938a3c865ab0d2d7f1f3ff9559"
    end
  end

  conflicts_with "sluis-source", because: "both install the sluis binary"

  def install
    bin.install "sluis"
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
