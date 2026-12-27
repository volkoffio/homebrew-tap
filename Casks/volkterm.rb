# Source-of-truth Homebrew cask for volkterm. scripts/release.sh copies it into
# volkoffio/homebrew-tap (Casks/volkterm.rb) on every publish and sets version + sha256.
cask "volkterm" do
  version "1.5.39"
  sha256 "f373dc0ef83e4e412d6279ce2348f594d215b530231fc9a447bc0fbe6dbbbf60"

  url "https://github.com/volkoffio/volkterm/releases/download/v#{version}/volkterm-#{version}.dmg"
  name "volkterm"
  desc "Tiled terminal on libghostty for running many coding agents at once"
  homepage "https://github.com/volkoffio/volkterm"

  depends_on macos: :sonoma

  app "volkterm.app"
  binary "#{appdir}/volkterm.app/Contents/MacOS/volktermctl", target: "volktermctl"

  # strip Homebrew's com.apple.quarantine: the fork's releases are not notarized, so
  # Gatekeeper would refuse to open a quarantined bundle, and brew re-stamps the
  # attribute on every fresh install and upgrade.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/volkterm.app"]
  end

  zap trash: [
    "~/Library/Application Support/volkterm",
    "~/Library/Preferences/com.volkoffhq.volkterm.plist",
    "~/Library/Saved Application State/com.volkoffhq.volkterm.savedState",
  ]
end
