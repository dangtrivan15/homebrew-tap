class ArchcanvasCli < Formula
  desc "Headless CLI that validates and resolves ArchCanvas architecture files"
  homepage "https://github.com/dangtrivan15/archcanvas"
  version "0.28.1"
  license "Elastic-2.0"

  # Each release asset is a standalone binary; check-releases.yml bumps the
  # version and these four sha256 values, in this order.
  on_macos do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-arm64"
      sha256 "1c1118b75bfc2c168293f5685a3aed6579595fae2fe8c7bcd797c6ad3b69f5e6"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-darwin-x64"
      sha256 "f5061335b97466066601aa42445ee95284dc7cfaee6d974956c8416b199e092f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-arm64"
      sha256 "58f18a4818454a24de0ec67c6ddf2716d5fddbe3d56e3146d6de56495c30e8e1"
    end
    on_intel do
      url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/archcanvas-linux-x64"
      sha256 "584f3415836d40255569b8d5ea364d60ffd0b79fe69a82f2373c097c59f411e4"
    end
  end

  def install
    bin.install Dir["archcanvas-*"].first => "archcanvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archcanvas version")
  end
end
