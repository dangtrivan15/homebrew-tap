class ArchcanvasCli < Formula
  desc "Headless CLI that validates and resolves ArchCanvas architecture files"
  homepage "https://github.com/dangtrivan15/archcanvas"
  version "0.38.0"
  license any_of: ["Elastic-2.0", "AGPL-3.0-only"]

  # Each release asset is a standalone binary; check-releases.yml bumps the
  # version and these four sha256 values, in this order.
  on_macos do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-arm64"
      sha256 "69983bd42a67d88894fd963ff122470c254d5a24e3bfc825c52983cc0136417a"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-x64"
      sha256 "8a9234df75a3adbd8298b3a57ff8b6764af0d717021ff4521fda47a9457a66c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-arm64"
      sha256 "8fb52477df48da54b3c72b9d1dc6eebb0d836735cfdd5a7d0101ff484cbf1f69"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-x64"
      sha256 "c77d8360654c223c5fb7108b0602ae78cbe76387c3dee4315fb8ff864e88f2c6"
    end
  end

  def install
    bin.install Dir["archcanvas-*"].first => "archcanvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archcanvas version")
  end
end
