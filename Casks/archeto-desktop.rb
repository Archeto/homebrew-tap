cask "archeto-desktop" do
  version "0.6.84"

  on_arm do
    sha256 "df1aab263f17a974d5f609a0c9a8c1b7cce2478e356a41c76a4e5d9c7d2b41b0"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.84/Archeto-0.6.84-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "ff4daebbb999960fe6b23fd8d134f3e5d6d61d408bdd2a6951972e728e78dc54"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.84/Archeto-0.6.84-macos-x86_64-unsigned.dmg"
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
