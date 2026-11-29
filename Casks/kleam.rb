cask "kleam" do
  version "1.1.0"
  sha256 "654e603995d878df3a373f039809a016e5b80ccbc28fc7319657d5e6052445f3"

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
