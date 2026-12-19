cask "archeto-desktop" do
  version "0.6.73"

  on_arm do
    sha256 "2dd325fff8aa35f267812ba1a8227930879deb7c9b7e3fe55554543b1f412d3e"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.73/Archeto-0.6.73-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "5fdb8238c5781064954f4c2413a8e67e5713839c04e0274eaaa2df1431ebc296"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.73/Archeto-0.6.73-macos-x86_64-unsigned.dmg"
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
