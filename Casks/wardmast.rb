cask "wardmast" do
  version "0.6.66"

  on_arm do
    sha256 "ffc02e2402ec05f70e4fcf2d2a1c815f695689b66747522013a811a345945291"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.66/Wardmast-0.6.66-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "e9b3a83129b23c5ea4d74896b247ce4e07f20035f4e559c4b4456c910b03c151"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.66/Wardmast-0.6.66-macos-x86_64-unsigned.dmg"
  end
  name "Wardmast"
  desc "Coordinator for AI coding agents (desktop app)"
  homepage "https://github.com/Wardmast/wardmast"

  depends_on macos: ">= :ventura"

  app "Wardmast.app"

  zap trash: [
    "~/Library/Application Support/Wardmast",
  ]
end
