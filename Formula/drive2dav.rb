class Drive2dav < Formula
  desc "A lightweight WebDAV server that supports multiple storages"
  homepage "https://github.com/vscodev/drive2dav"
  version "0.5.5"

  if OS.mac?
    if Hardware::CPU.arm? || Hardware::CPU.in_rosetta2?
      url "https://github.com/vscodev/drive2dav/releases/download/v0.5.5/drive2dav-macos-arm64.tar.gz"
      sha256 "3e86c98a7443467cf38430c69e5565f29f7463a1a4fbdaa2a5f8a13071d0af40"
    else
      url "https://github.com/vscodev/drive2dav/releases/download/v0.5.5/drive2dav-macos-amd64.tar.gz"
      sha256 "60cd074eac761f27fd0c81d38aed794eaf1ced50beaf2d8353b5b38b07b541ce"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vscodev/drive2dav/releases/download/v0.5.5/drive2dav-linux-arm64.tar.gz"
      sha256 "fd8e885535b3f70a303a42914a0ccbda16f686d5d82975f719514a8765e80582"
    else
      url "https://github.com/vscodev/drive2dav/releases/download/v0.5.5/drive2dav-linux-amd64.tar.gz"
      sha256 "71cce64a97a15dd89de0a96cc4249ba733e7a3f9ebbe4f7139d5ee366588e18e"
    end
  else
    odie "Unsupported platform. Please submit a bug report here: https://github.com/vscodev/drive2dav/issues\n#{OS.report}"
  end

  def install
    bin.install "drive2dav"
    generate_completions_from_executable(bin/"drive2dav", "completion")
  end

  service do
    run [bin/"drive2dav", "serve"]
    keep_alive crashed: true
    log_path var/"log/drive2dav.log"
    error_log_path var/"log/drive2dav.log"
  end

  test do
    assert_match "drive2dav version #{version}", shell_output("#{bin}/drive2dav -v")
  end
end