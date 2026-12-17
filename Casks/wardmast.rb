cask "wardmast" do
  version "0.6.65"

  on_arm do
    sha256 "d3db8193b863751f0c9b65ffd7027c5cfd54214afe4ab2dc3ec5874c981a7f45"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.65/Wardmast-0.6.65-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "19bb2b2039277260b4bf7a8c714b32db337dfa7caa3913d272532d8094489f76"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.65/Wardmast-0.6.65-macos-x86_64-unsigned.dmg"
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
