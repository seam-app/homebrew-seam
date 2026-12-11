cask "seam" do
  version "0.8.4"
  sha256 "afb6580c44c69b9893c6d526fa430d53b4e2bbd1199a6eeda1e30800d74a6963"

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
