# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.52.1 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.52.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.52.1/sluis-v0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "3ef37679ed55b0e30ec0daba2ecd63f380462d4240933b1f81feb045e9765898"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.52.1/sluis-v0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "a16d14ff661d58a91963716765e7a1f8f3ef0e65fb26bd52da80e3faf14c755a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.52.1/sluis-v0.52.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5105443a8860265d1bd6b158fe5bc6ff3d170b322ca68b5d24b9a98fb46def6"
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
