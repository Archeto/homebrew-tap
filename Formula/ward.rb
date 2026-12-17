class Ward < Formula
  desc "Command-line client for Wardmast (an Erlang escript)"
  homepage "https://github.com/Wardmast/wardmast"
  url "https://github.com/Wardmast/wardmast/releases/download/v0.6.65/ward"
  version "0.6.65"
  sha256 "54237e9a425613a051fd591e4f49bbfc2e2b27310fd186e6e2cdb2de3d03204a"
  license :cannot_represent

  depends_on "erlang"

  def install
    bin.install "ward"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward version")
  end
end
