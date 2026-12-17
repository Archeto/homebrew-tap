class Ward < Formula
  desc "Command-line client for Wardmast (an Erlang escript)"
  homepage "https://github.com/Wardmast/wardmast"
  url "https://github.com/Wardmast/wardmast/releases/download/v0.6.67/ward"
  version "0.6.67"
  sha256 "f2ab4a7651cbb6261116ac5d9f66150c312e3a0cd82a95788183f03a793deb4a"
  license :cannot_represent

  depends_on "erlang"

  def install
    bin.install "ward"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward version")
  end
end
