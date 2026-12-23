cask "sottle" do
  version "0.5.0-beta.2"
  sha256 "13ed8e04aeb514aba48f8524289c1c58174e53834f2ed8d902ad1267b63957b6"

  url "https://github.com/sottle/sottle/releases/download/v#{version}/Sottle-#{version}-arm64.dmg",
      verified: "github.com/sottle/sottle/"
  name "Sottle"
  desc "Local-first knowledge archive and MCP memory layer for macOS"
  homepage "https://sottle.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Sottle.app"

  postflight do
    # Beta builds are ad-hoc signed until Apple Developer ID notarization is enabled.
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Sottle.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Sottle",
    "~/Library/Caches/build.mageek.sottle",
    "~/Library/HTTPStorages/build.mageek.sottle",
    "~/Library/Preferences/build.mageek.sottle.plist",
    "~/Library/Saved Application State/build.mageek.sottle.savedState",
  ]
end
