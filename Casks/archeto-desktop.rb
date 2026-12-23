cask "archeto-desktop" do
  version "0.6.77"

  on_arm do
    sha256 "c82dad8613b6476eaa5099d6c5c7d171956f04224b6145eefe2eb62986024e16"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.77/Archeto-0.6.77-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "5afb79a66c777ca11846a5c3a001861b38b6f49af4fe7fc6bbb1b38e8a65f202"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.77/Archeto-0.6.77-macos-x86_64-unsigned.dmg"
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
