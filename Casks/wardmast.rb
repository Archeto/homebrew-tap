cask "wardmast" do
  version "0.6.67"

  on_arm do
    sha256 "68bdb452cd0058556d76d0f7fd5ae9499123d9006cba5700dc754faf81131afa"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.67/Wardmast-0.6.67-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "e6e8f6244b586e64b2fe8c07b9096f35cc07de0d30fe9f1b56ceb62fef699589"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.67/Wardmast-0.6.67-macos-x86_64-unsigned.dmg"
  end
  name "Wardmast"
  desc "Coordinator for AI coding agents (desktop app)"
  homepage "https://github.com/Wardmast/wardmast"

  depends_on macos: ">= :ventura"

  app "Wardmast.app"

  zap trash: [
    "~/Library/Application Support/Wardmast",
  ]
end
