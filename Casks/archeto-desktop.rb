cask "archeto-desktop" do
  version "0.6.83"

  on_arm do
    sha256 "25524afcdf40e6ed9d757917174b6ffebfcf9be3f6df0c417d1b71e04cfcd64b"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.83/Archeto-0.6.83-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "c05a780ee9eaeedcb1418928b4c5ebfbd06656fe9377b24fd0afcd30378fe9b2"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.83/Archeto-0.6.83-macos-x86_64-unsigned.dmg"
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
