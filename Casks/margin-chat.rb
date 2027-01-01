cask "margin-chat" do
  version "0.1.24"
  sha256 "c67661642e79ab869efd624117adcf8117f8cf9f87b05108fb5f316e0aa446fd"

  url "https://github.com/jmsundin/margin-chat/releases/download/desktop-v#{version}/Margin-Chat-#{version}-mac-universal.dmg",
      verified: "github.com/jmsundin/margin-chat/"
  name "Margin Chat"
  desc "Markdown notes with margin notes, maps and AI"
  homepage "https://www.marginchat.com/"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  # The app updates itself, so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: ">= :monterey"

  app "Margin Chat.app"

  # Margin Chat is signed ad hoc, not notarized by Apple. Homebrew marks the
  # download as quarantined, and macOS would block the first open; installing
  # with brew is the person's choice to trust this app, so the mark is removed
  # from Margin Chat alone.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Margin Chat.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Margin Chat",
    "~/Library/Caches/com.marginchat.desktop",
    "~/Library/Caches/com.marginchat.desktop.ShipIt",
    "~/Library/Logs/Margin Chat",
    "~/Library/Preferences/com.marginchat.desktop.plist",
    "~/Library/Saved Application State/com.marginchat.desktop.savedState",
  ]
end
