class OsTracker < Formula
  desc "Lightweight daemon to track active OS in real time"
  homepage "https://github.com/mael-app/os-tracker"
  url "https://github.com/mael-app/os-tracker/releases/download/v0.1.0/os-tracker-macos.tar.gz"
  sha256 "5b1b377314adb71bc48a939a0e3cc7e0742eb063d14bbf2cc58602c28853cf34"
  version "0.1.0"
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
