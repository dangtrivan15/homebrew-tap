class ArchcanvasCli < Formula
  desc "Headless CLI that validates and resolves ArchCanvas architecture files"
  homepage "https://github.com/dangtrivan15/archcanvas"
  version "0.40.0"
  license any_of: ["Elastic-2.0", "AGPL-3.0-only"]

  # Each release asset is a standalone binary; check-releases.yml bumps the
  # version and these four sha256 values, in this order.
  on_macos do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-arm64"
      sha256 "f965174e7670eea1495200c4c89de842ad1cbe8e59adcf8198f6519453e4d139"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-x64"
      sha256 "a0b7df5d3131e8c9e580d9e42609f845fd52dbffc71ac802208b364315f8887e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-arm64"
      sha256 "45b85651050ebdb9fea065985ca6d8523d7ef137ee71535b52f09ee25583a527"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-x64"
      sha256 "7f2646ba20c28bf72b68916af9177357390e152704254ee9c2070f6cd9f26648"
    end
  end

  def install
    bin.install Dir["archcanvas-*"].first => "archcanvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archcanvas version")
  end
end
