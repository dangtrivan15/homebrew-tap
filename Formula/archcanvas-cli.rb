class ArchcanvasCli < Formula
  desc "Headless CLI that validates and resolves ArchCanvas architecture files"
  homepage "https://github.com/dangtrivan15/archcanvas"
  version "0.34.0"
  license "Elastic-2.0"

  # Each release asset is a standalone binary; check-releases.yml bumps the
  # version and these four sha256 values, in this order.
  on_macos do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-arm64"
      sha256 "a8cd9ee534755e353288369c17f99aa37788cfc711c2badc1762f1553da21109"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-x64"
      sha256 "d630da712fc7be63049d9764c168554b94aac60aa6fad925fca13ba6a4777180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-arm64"
      sha256 "bc398ff7d5d9e7a47d25895f8214717c8d110d089ef489c131b79e6cc23ddeff"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-x64"
      sha256 "71e9b7f2fbb7034b5d1d94cfe5a0ff1763b1bfcb4ca509d44f1241346335db30"
    end
  end

  def install
    bin.install Dir["archcanvas-*"].first => "archcanvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archcanvas version")
  end
end
