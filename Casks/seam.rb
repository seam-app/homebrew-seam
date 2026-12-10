cask "seam" do
  version "0.8.3"
  sha256 "e8efd4df0e8ab1e79edaf89cb3d35778f62387ffb8bc91f0c0d2df23c7f2477d"

  url "https://github.com/zrscom/Seam/releases/download/v#{version}/Seam_#{version}_universal.dmg"
  name "Seam"
  desc "One mouse, keyboard, clipboard and audio across Windows and macOS computers"
  homepage "https://github.com/zrscom/Seam"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Seam.app"

  # Seam is signed with the project's own certificate, not an Apple Developer ID.
  # Without this step macOS blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Seam.app"]
  end

  uninstall quit: "app.seam.desktop"

  zap trash: "~/Library/Application Support/Seam"
end
