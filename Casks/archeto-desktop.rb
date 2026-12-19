cask "archeto-desktop" do
  version "0.6.74"

  on_arm do
    sha256 "86f8192efb24046bf7ecee221bb88a613001061b5ef972004d4faea420404797"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.74/Archeto-0.6.74-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "d2deea29b5f1e989f90ec994ad73140a0e6778fef1bf4c0b458540997b8d550c"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.74/Archeto-0.6.74-macos-x86_64-unsigned.dmg"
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
