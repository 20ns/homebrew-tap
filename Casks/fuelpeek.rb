cask "fuelpeek" do
  version "1.1.3"
  sha256 "5f1ab45b2df88b9cd4e708b39c652c8ef5bd52c89ce9a89c0eb9b804ce0f9155"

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
