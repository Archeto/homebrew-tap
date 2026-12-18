class Archeto < Formula
  desc "Command-line client for Archeto (an Erlang escript)"
  homepage "https://github.com/Archeto/archeto"
  url "https://github.com/Archeto/archeto/releases/download/v0.6.69/archeto"
  version "0.6.69"
  sha256 "75db9d0952c965d437d6d5d9dd623c2c7c8f2f4e5cb9a9ffda3943a51308dbf1"
  license :cannot_represent

  depends_on "erlang"

  # `archeto` replaces the old `ward` formula (R3, docs/rename/archeto.md). The old
  # Wardmast/homebrew-tap forwards `ward` here through its tap_migrations.json
  # (packaging/homebrew/old-tap), so no `conflicts_with` is needed: a migrated
  # `ward` is this formula, and a conflict with itself would block the upgrade.

  def install
    bin.install "archeto"
    # The short alias.
    bin.install_symlink "archeto" => "ato"
    # `ward` and `wm` keep working for old scripts: a notice, then the same CLI.
    %w[ward wm].each do |legacy|
      (bin/legacy).write <<~SH
        #!/bin/sh
        echo '#{legacy}: note: `#{legacy}` is deprecated; use `archeto` (or `ato`) instead.' >&2
        exec "#{bin}/archeto" "$@"
      SH
      chmod 0755, bin/legacy
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archeto version")
    assert_match version.to_s, shell_output("#{bin}/ato version")
  end
end
