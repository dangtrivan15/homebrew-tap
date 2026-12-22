class ArchcanvasCli < Formula
  desc "Headless CLI that validates and resolves ArchCanvas architecture files"
  homepage "https://github.com/dangtrivan15/archcanvas"
  version "0.33.1"
  license "Elastic-2.0"

  # Each release asset is a standalone binary; check-releases.yml bumps the
  # version and these four sha256 values, in this order.
  on_macos do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-arm64"
      sha256 "d4bfeb72fb602badd1d45be2adfd54fcf00f7c7f1c92413830585db071df0249"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-x64"
      sha256 "266f0c16945496ecf5f7ac524ac152437bf085b3439188abc245ec4b27ea6307"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-arm64"
      sha256 "ff6aafa4a4e5aa7ab59f984a7e4ce75f0cb206ac4d8c42c80e0c38681964248e"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-x64"
      sha256 "1c0508b2626e94f4ffc67ce457f20a1753ddd2c87709de5e617ffacf2c63d539"
    end
  end

  def install
    bin.install Dir["archcanvas-*"].first => "archcanvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archcanvas version")
  end
end
