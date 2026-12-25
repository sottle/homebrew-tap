cask "sottle" do
  version "0.5.0-beta.4"
  sha256 "5862be54c0dd7e50abf71dad64bc1d12d52b8c043a2c5c3fa2874686df172acf"

  url "https://github.com/sottle/sottle/releases/download/v#{version}/Sottle-#{version}-arm64.dmg"
  name "Sottle"
  desc "Local-first knowledge archive and MCP memory layer"
  homepage "https://sottle.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Sottle.app"

  postflight_steps do
    # Beta builds are ad-hoc signed until Apple Developer ID notarization is enabled.
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Sottle.app"],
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
