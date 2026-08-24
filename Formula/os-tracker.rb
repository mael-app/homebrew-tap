class OsTracker < Formula
  desc "Lightweight daemon to track active OS in real time"
  homepage "https://github.com/mael-app/os-tracker"
  url "https://github.com/mael-app/os-tracker/releases/download/v0.3.0/os-tracker-macos.tar.gz"
  sha256 "e73ac2c4890b1761613b042e5566e397193aaf060429dd759b2c5d2df99d65fb"
  version "0.3.0"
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
