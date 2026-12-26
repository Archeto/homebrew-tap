cask "archeto-desktop" do
  version "0.6.82"

  on_arm do
    sha256 "ed0727171ed15462b36224b927cd44bf576265d86b7c5432ec47dfc616927da1"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.82/Archeto-0.6.82-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "742415929519c440008d74ae4ba8fb18d6c68a3fe835588dec754f733fe8cf4d"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.82/Archeto-0.6.82-macos-x86_64-unsigned.dmg"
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
