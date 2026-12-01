class Neokikoeru < Formula
  desc "High-performance streaming media server for DLsite voice works"
  homepage "https://github.com/vscodev/neokikoeru"
  version "3.34.7"

  if OS.mac?
    if Hardware::CPU.arm? || Hardware::CPU.in_rosetta2?
      url "https://github.com/vscodev/neokikoeru/releases/download/v3.34.7/neokikoeru-macos-arm64.tar.gz"
      sha256 "43343386511778012e369971deb51e52238fc4272f5eed488bb3be5fc12e2bb6"
    else
      url "https://github.com/vscodev/neokikoeru/releases/download/v3.34.7/neokikoeru-macos-amd64.tar.gz"
      sha256 "73c49f0f3bdc74e54ec3aa28328bf5f7cd9b2af48ff689e936d90bb8734925e7"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vscodev/neokikoeru/releases/download/v3.34.7/neokikoeru-linux-arm64.tar.gz"
      sha256 "a6c49647c72641ffc23f61de6ec0d9f0cd20eee333558ad550b79ffdaf48b79a"
    else
      url "https://github.com/vscodev/neokikoeru/releases/download/v3.34.7/neokikoeru-linux-amd64.tar.gz"
      sha256 "4f4eaf5ea637009ca83a0cf097bf536de02f9584525b170525ab934a16c14e25"
    end
  else
    odie "Unsupported platform. Please submit a bug report here: https://github.com/vscodev/neokikoeru/issues\n#{OS.report}"
  end

  def install
    bin.install "neokikoeru"
    generate_completions_from_executable(bin/"neokikoeru", "completion")
  end

  service do
    run [bin/"neokikoeru", "serve"]
    keep_alive crashed: true
    log_path var/"log/neokikoeru.log"
    error_log_path var/"log/neokikoeru.log"
  end

  test do
    assert_match "neokikoeru version #{version}", shell_output("#{bin}/neokikoeru -v")
  end
end