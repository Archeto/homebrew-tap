cask "wardmast" do
  version "0.6.63"

  on_arm do
    sha256 "ee6aacd58882bb777bc7cd911ee5747edcf430b17c999210b346b46f1d73e9a6"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.63/Wardmast-0.6.63-macos-arm64-unsigned.dmg"
  end
  on_intel do
    sha256 "2411e9d1e49b819d210f6a19f1779f121b43842fea940197794167c1e3ac3aaa"
    url "https://github.com/Wardmast/wardmast/releases/download/v0.6.63/Wardmast-0.6.63-macos-x86_64-unsigned.dmg"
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
