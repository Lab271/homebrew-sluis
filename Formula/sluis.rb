# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.53.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.53.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.53.1/sluis-v0.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "278c749ea05184c25b88d8b8951b45a31e3e68ccc9a1d7d1fd9f446010ab6c22"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.1/sluis-v0.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "c0f5599986db7c69f411b6e1d873cb99df0d165656e13582fbc99253e0bc0d42"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.1/sluis-v0.53.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51bf94d1665d3a252d2bf9ef3a0ac0444c4af24491b7cae767c3495ce4c29191"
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
