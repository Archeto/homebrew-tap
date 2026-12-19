cask "archeto-desktop" do
  version "0.6.72"

  on_arm do
    sha256 "881fa1aece1b2c4cf75a96b19c5fa37f6d02e895fd9399cc16be5194113b06fd"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.72/Archeto-0.6.72-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "c84d124d62708cb64c1f91486e77d9d47fc03d417b7ee1813c5f3b5608cd95b7"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.72/Archeto-0.6.72-macos-x86_64-unsigned.dmg"
  end
  name "Archeto"
  desc "Coordinator for AI coding agents (desktop app)"
  homepage "https://github.com/Archeto/archeto"

  depends_on macos: ">= :ventura"

  app "Archeto.app"

  zap trash: [
    "~/Library/Application Support/Wardmast",
  ]
end
