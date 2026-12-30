class Clutch < Formula
  desc "Keyboard shortcuts and contextual overlay for yabai on macOS"
  homepage "https://github.com/lipefree/clutch"
  url "https://github.com/lipefree/clutch/releases/download/v0.1.0/clutch-0.1.0-macos-universal.tar.gz"
  sha256 "e9d25248b0144acb01befdfb5df5f8026875f50486ae9c23f3f4721e842cd644"

  depends_on macos: :big_sur

  def install
    bin.install "clutch"
  end

  def caveats
    <<~EOS
      Clutch requires yabai to be installed and running separately.
      Quit any copy started with swift run before starting the service.
      Hold Option to see your shortcuts. Release Option to hide the overlay.
    EOS
  end

  service do
    run opt_bin/"clutch"
    run_at_load true
    keep_alive successful_exit: false
    process_type :interactive
    error_log_path var/"log/clutch.log"
  end

  test do
    assert_equal "clutch #{version}", shell_output("#{bin}/clutch --version").strip
  end
end
