cask "archeto-desktop" do
  version "0.6.80"

  on_arm do
    sha256 "5463bfd00d55a51fd3ea66a70c364ac588e37ed987ea754c607b599bfca6914a"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.80/Archeto-0.6.80-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "310f64fda068b49a22ab12d3b9f79968cb23a0a795674ff089a0d5927e0b5a9b"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.80/Archeto-0.6.80-macos-x86_64-unsigned.dmg"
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
