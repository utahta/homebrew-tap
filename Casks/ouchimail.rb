cask "ouchimail" do
  version "0.5.0"
  sha256 "ab665ec90ceb3551c940948fd7413301ca3c1cf31f130d4c0d1839a50de3a205"

  url "https://github.com/utahta/ouchimail/releases/download/v#{version}/ouchimail-#{version}-arm64-mac.zip"
  name "ouchimail"
  desc "Several personal Gmail accounts in one window"
  homepage "https://github.com/utahta/ouchimail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ouchimail.app"

  # ouchimail is not notarized, so macOS refuses to open the quarantined
  # download, claiming the app is damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ouchimail.app"]
  end

  zap trash: [
    "~/Library/Application Support/ouchimail",
    "~/Library/Preferences/com.utahta.ouchimail.plist",
    "~/Library/Saved Application State/com.utahta.ouchimail.savedState",
  ]
end
