cask "fuelpeek" do
  version "1.1.1"
  sha256 "bf747bd26a4030f3dabe6aae547fe0c7b9601b109a1e9552ebe164c66071ceaa"

  url "https://github.com/20ns/FuelPeek/releases/download/v#{version}/FuelPeek.dmg"
  name "FuelPeek"
  desc "Codex, Claude Code and Antigravity usage limits in the menu bar"
  homepage "https://github.com/20ns/FuelPeek"

  depends_on macos: :sonoma

  app "FuelPeek.app"

  # Releases are ad-hoc signed but not notarized, so skip the Gatekeeper prompt for brew installs.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FuelPeek.app"]
  end

  uninstall quit: "io.github.20ns.CodexPeek"

  zap trash: [
    "~/Library/Application Support/CodexPeek",
    "~/Library/Preferences/io.github.20ns.CodexPeek.plist",
  ]
end
