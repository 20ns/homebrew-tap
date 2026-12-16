cask "fuelpeek" do
  version "1.1.0"
  sha256 "4fea43fb7c02ec1a115fae02ee1966125f84b510406f792850942501bb58bd29"

  url "https://github.com/20ns/FuelPeek/releases/download/v#{version}/FuelPeek.dmg"
  name "FuelPeek"
  desc "Codex, Claude Code and Antigravity usage limits in the menu bar"
  homepage "https://github.com/20ns/FuelPeek"

  depends_on macos: ">= :sonoma"

  app "FuelPeek.app"

  # Releases are ad-hoc signed but not notarized, so skip the Gatekeeper prompt for brew installs.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/FuelPeek.app"]
  end

  uninstall quit: "io.github.20ns.CodexPeek"

  zap trash: [
    "~/Library/Application Support/CodexPeek",
    "~/Library/Preferences/io.github.20ns.CodexPeek.plist",
  ]
end
