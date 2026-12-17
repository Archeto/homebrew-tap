class Ward < Formula
  desc "Command-line client for Wardmast (an Erlang escript)"
  homepage "https://github.com/Wardmast/wardmast"
  url "https://github.com/Wardmast/wardmast/releases/download/v0.6.66/ward"
  version "0.6.66"
  sha256 "5d56476eee5e05d6fc60bfff6f11cfc95bcc41a4d2905d90eb64bc7876777b87"
  license :cannot_represent

  depends_on "erlang"

  def install
    bin.install "ward"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward version")
  end
end
