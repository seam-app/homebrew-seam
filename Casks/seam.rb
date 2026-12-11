cask "seam" do
  version "0.8.5"
  sha256 "b2e554a19e3bbf6997a12b546b59f36a7dd77d4027a3b87126ccbbd1193f3553"

  url "https://github.com/seam-app/Seam/releases/download/v#{version}/Seam_#{version}_universal.dmg"
  name "Seam"
  desc "One mouse, keyboard, clipboard and audio across Windows and macOS computers"
  homepage "https://github.com/seam-app/Seam"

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
