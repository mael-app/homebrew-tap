class OsTracker < Formula
  desc "Lightweight daemon to track active OS in real time"
  homepage "https://github.com/mael-app/os-tracker"
  url "https://github.com/mael-app/os-tracker/releases/download/v0.1.1/os-tracker-macos.tar.gz"
  sha256 "a0e218df698f3496d25cdcf2fd6d56ca66b420e9effcc78ff68781a4ee07af95"
  version "0.1.1"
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
