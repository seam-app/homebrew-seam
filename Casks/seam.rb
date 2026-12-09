cask "seam" do
  version "0.8.1"
  sha256 "abc7ffcd709682e6a4ec09b1eb6ecd267a30f1454ec56a45666d7d4ce49712e4"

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
