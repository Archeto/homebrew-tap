cask "archeto-desktop" do
  version "0.6.69"

  on_arm do
    sha256 "2be79fdf51e4262e0c1ba32ae3e46924d9239e4ff697ff485eeb4373bbc88fa5"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.69/Wardmast-0.6.69-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "e891afe759c7a7d010742bcd9a91ce586b55541772ee900c3b56d4a5ded4813b"
    url "https://github.com/Archeto/archeto/releases/download/v0.6.69/Wardmast-0.6.69-macos-x86_64-unsigned.dmg"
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
