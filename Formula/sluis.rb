# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.53.3 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.53.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.53.3/sluis-v0.53.3-aarch64-apple-darwin.tar.gz"
      sha256 "12065f7b751ddf27fd0bd000179aef4671a36ca79305ee9ff43680451285f5e3"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.3/sluis-v0.53.3-x86_64-apple-darwin.tar.gz"
      sha256 "876999d1198bf6f8bd1ed08c636ba3b3400e743266a12a0af8ddf975a4bd3236"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.53.3/sluis-v0.53.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f386fef43a6c7bad17e1f56321e69e0229d256cfd14b055f45e999d6024e7c24"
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
