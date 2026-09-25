class OsTracker < Formula
  desc "Lightweight daemon to track active OS in real time"
  homepage "https://github.com/mael-app/os-tracker"
  url "https://github.com/mael-app/os-tracker/releases/download/v0.4.0/os-tracker-macos.tar.gz"
  sha256 "58638e8c954438d2a146d25a84c1ff8de5bf7924d02547d8d92978ec7b385487"
  version "0.4.0"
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
