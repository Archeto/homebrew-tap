class Ward < Formula
  desc "Command-line client for Wardmast (an Erlang escript)"
  homepage "https://github.com/Wardmast/wardmast"
  url "https://github.com/Wardmast/wardmast/releases/download/v0.6.63/ward"
  version "0.6.63"
  sha256 "465f11a1aeded6bfe7087d9e17fbd67671cd2e5e0f7a799f301f7ce56bd2571d"
  license :cannot_represent

  depends_on "erlang"

  def install
    bin.install "ward"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward version")
  end
end
