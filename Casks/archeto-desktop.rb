cask "archeto-desktop" do
  version "0.6.71"

  on_arm do
    sha256 "fce247c2c79ae2ec5387c837ebf2a473cbf45bf3fd20333c3c5082b1a82e6a71"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.71/Archeto-0.6.71-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "366ac99b5739ba943213369c79ef77ef2d6eacf593161f564a18869180d078ef"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.71/Archeto-0.6.71-macos-x86_64-unsigned.dmg"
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
