cask "dishylink" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "643a9ab063a381f0e1b34d2301b32a0452451c2c449a757c27464801a3dd3756",
         intel: "0e30a31b3acd1bac805cc31e1b98d757b3b7adbd441d955758d2ca7a1b448196"

  url "https://github.com/DaveyHert/Dishylink/releases/download/v#{version}/Dishylink-#{version}-#{arch}.dmg"
  name "Dishylink"
  desc "Monitor the performance and health of a Starlink dish"
  homepage "https://github.com/DaveyHert/Dishylink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Dishylink.app"

  # The app is ad-hoc signed, not notarized: without this, Gatekeeper blocks
  # the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Dishylink.app"]
  end

  uninstall quit: "com.dishylink.app"

  zap trash: [
    "~/Library/Application Support/Dishylink",
    "~/Library/Preferences/com.dishylink.app.plist",
    "~/Library/Saved Application State/com.dishylink.app.savedState",
  ]
end
