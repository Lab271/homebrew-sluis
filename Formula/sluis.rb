# Template for lab271/homebrew-sluis Formula/sluis.rb. The release workflow
# fills in 0.52.0 and the @SHA_*@ checksums and pushes the result.
class Sluis < Formula
  desc "Sovereign software supply chain proxy"
  homepage "https://github.com/lab271/sluis"
  version "0.52.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lab271/sluis/releases/download/v0.52.0/sluis-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "167c528e595cc4058851038db620f592ff48c7043228da0cf65a9ce77c7d00fd"
    end
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.52.0/sluis-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cc1aa5d4dfab4d38ce9c2d353c69578b49f6efef601b29bfa26bf73019959c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lab271/sluis/releases/download/v0.52.0/sluis-v0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e25cc1bc9ac8c821a67ebf472f7002ba942e7e0c3e0d3032a7da26a5e3cc279"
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
