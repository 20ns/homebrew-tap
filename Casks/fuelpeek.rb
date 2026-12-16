cask "fuelpeek" do
  version "1.1.2"
  sha256 "174247d5bdcde21b19e4e99a3600feca25eca2a413e836c523a09455c2944391"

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
