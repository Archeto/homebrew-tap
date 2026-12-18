cask "archeto-desktop" do
  version "0.6.70"

  on_arm do
    sha256 "b13bc286bcb918ad05ef2ea88cd57a147f4e4863ac41e837a7b8cf325aa36582"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.70/Wardmast-0.6.70-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "9fa0101b15afc0f441159931b42b7a97d06600e70cb398883a60292ad4049d47"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.70/Wardmast-0.6.70-macos-x86_64-unsigned.dmg"
  end
  name "Wardmast"
  desc "Coordinator for AI coding agents (desktop app)"
  homepage "https://github.com/Archeto/archeto"

  depends_on macos: ">= :ventura"

  app "Wardmast.app"

  zap trash: [
    "~/Library/Application Support/Wardmast",
  ]
end
