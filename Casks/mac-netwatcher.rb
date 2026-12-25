cask "mac-netwatcher" do
  version "1.2.0"
  sha256 "6e5d67b98c69abd0c43be934a552e2b2c1ba97febd6296647959e26a4b0ef140"

  url "https://github.com/seupedro/mac-netwatcher/releases/download/v#{version}/mac-netwatcher-#{version}.zip"
  name "Mac Netwatcher"
  desc "Menu bar app that shows if the internet is up and logs every outage"
  homepage "https://github.com/seupedro/mac-netwatcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mac Netwatcher.app"

  # The app is ad-hoc signed, not notarized: without this, Gatekeeper blocks
  # the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mac Netwatcher.app"]
  end

  uninstall quit: "xyz.paralaxe.netwatch"

  zap trash: [
    "~/.netwatch",
    "~/Library/Logs/Netwatch.log",
  ]

  caveats <<~EOS
    To start Mac Netwatcher at login, add it in
      System Settings → General → Login Items
  EOS
end
