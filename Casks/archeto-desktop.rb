cask "archeto-desktop" do
  version "0.6.81"

  on_arm do
    sha256 "1f0b66646bd8480211525553a2d71571cb4d01704a7db7f4a1141999cc35f44e"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.81/Archeto-0.6.81-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "06f5095252ae4d838b418ebc43c2737c9d0ec80e288fb5a02aae1ff1b8f64078"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.81/Archeto-0.6.81-macos-x86_64-unsigned.dmg"
  end
  name "Archeto"
  desc "Coordinator for AI coding agents (desktop app)"
  homepage "https://github.com/Archeto/archeto"

  # Casks have no `license` stanza (that DSL is formula-only), so the SPDX id
  # FSL-1.1-ALv2 cannot go here. The app bundle carries it in its own metadata
  # (desktop/src-tauri/tauri.conf.json, bundle.license).

  depends_on macos: ">= :ventura"

  app "Archeto.app"

  zap trash: [
    "~/Library/Application Support/Wardmast",
  ]
end
