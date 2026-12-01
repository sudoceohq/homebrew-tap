cask "kleam" do
  version "1.2.0"
  sha256 "21030dcdc4e40f7b21ad9f446ee863fac3292f7160219a1b8ca5899d66e62d0f"

  url "https://github.com/sudoceohq/kleam/releases/download/v#{version}/Kleam-v#{version}-macos.zip"
  name "Kleam"
  desc "Menu bar app that plays mechanical keyboard and mouse sounds"
  homepage "https://sudoceohq.github.io/kleam/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kleam.app"

  zap trash: "~/Library/Preferences/com.kleam.mac.plist"

  caveats do
    unsigned_accessibility
    <<~EOS
      Kleam is ad-hoc signed and is not notarized. Homebrew still
      quarantines the download, so macOS Gatekeeper will block the
      first launch. Approve it with System Settings → Privacy &
      Security → Open Anyway. Control-click Open is not a reliable
      bypass on macOS 15 or later.
    EOS
  end
end
