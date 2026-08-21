class OsTracker < Formula
  desc "Lightweight daemon to track active OS in real time"
  homepage "https://github.com/mael-app/os-tracker"
  url "https://github.com/mael-app/os-tracker/releases/download/v0.2.1/os-tracker-macos.tar.gz"
  sha256 "b285937875411bd27934bde7f9005d813d40726f963862014436ebb828ae33cb"
  version "0.2.1"
  license "MIT"

  def install
    bin.install "os-tracker"
  end

  service do
    run [opt_bin/"os-tracker"]
    keep_alive true
    log_path var/"log/os-tracker.log"
    error_log_path var/"log/os-tracker.err.log"
  end

  test do
    assert_match "os-tracker", shell_output("#{bin}/os-tracker --version")
  end
end
