cask "archeto-desktop" do
  version "0.6.76"

  on_arm do
    sha256 "da79275628fb93e06ea481115ca69431c60e64aabc207e0c9ec580f8b6573f56"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.76/Archeto-0.6.76-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "9c47aef7dfb881c07165b6f748306f186aa562274b7fcefe85f60a3942eb0da0"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.76/Archeto-0.6.76-macos-x86_64-unsigned.dmg"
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
