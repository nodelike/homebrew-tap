cask "sikemux" do
  version "0.6.8"
  sha256 "c5cb1383d96a272c9353d2c6019657ff0497f6920aa0bd47e492e0590bedb12e"

  url "https://github.com/nodelike/sikemux/releases/download/v#{version}/Sikemux_#{version}_aarch64.dmg"
  name "Sikemux"
  desc "Open-source software factory for Claude Code, Codex and other coding agents"
  homepage "https://sikemux.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Sikemux.app"

  zap launchctl: "com.nodelike.sikemux.core",
      trash:     [
        "~/.config/sikemux",
        "~/Library/Application Support/com.nodelike.sikemux",
        "~/Library/Caches/com.nodelike.sikemux",
        "~/Library/Caches/com.nodelike.sikemux.notch",
        "~/Library/HTTPStorages/com.nodelike.sikemux",
        "~/Library/HTTPStorages/com.nodelike.sikemux.binarycookies",
        "~/Library/LaunchAgents/com.nodelike.sikemux.core.plist",
        "~/Library/Logs/com.nodelike.sikemux",
        "~/Library/Preferences/com.nodelike.sikemux.notch.plist",
        "~/Library/Preferences/com.nodelike.sikemux.plist",
        "~/Library/WebKit/com.nodelike.sikemux",
      ]
end
