cask "archcanvas" do
  version "0.24.0"

  on_arm do
    url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/ArchCanvas-aarch64.dmg"
    sha256 "8ebd14a087ac505e1bf27c363a9b31b70d07c1ff1d127deb5e36e8a497747ca8"
  end

  on_intel do
    url "https://github.com/dangtrivan15/archcanvas/releases/download/v#{version}/ArchCanvas-x64.dmg"
    sha256 "15c56bd2dcd32ab811a558214a90ea4f0f3fc61dc0a772be88b2957ff83aaad3"
  end

  name "ArchCanvas"
  desc "Visual architecture canvas for designing and documenting software systems"
  homepage "https://github.com/dangtrivan15/archcanvas"

  deprecate! date: "2026-12-09", because: "is retired: use the web app at https://app.archcanvas.dev or the archcanvas-cli formula"

  app "ArchCanvas.app"

  zap trash: [
    "~/Library/Application Support/com.archcanvas.desktop",
    "~/Library/Caches/com.archcanvas.desktop",
    "~/Library/Preferences/com.archcanvas.desktop.plist",
  ]
end
