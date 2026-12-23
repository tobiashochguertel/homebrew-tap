class BrewHooks < Formula
  desc "Pre/post hook mechanism for Homebrew via a fast brew PATH shim"
  homepage "https://github.com/tobiashochguertel/brew-hooks"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-arm64"
      sha256 "0f163cfb63805ae189a94f20ad8bd6e5f537a695e4396ceb34bd3992e79c79b3"
    end
    on_intel do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-x64"
      sha256 "00f01cd6490a2f1aa8ff7b5576237be34884210cfe0760f591c3301f30ec2a28"
    end
  end
  on_linux do
    url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-linux-x64"
    sha256 "33330e801061fc18a7ec6ab07ab6bcc57a0c6f5ed5e356299f51a6da0a4dbd86"
  end

  def install
    # Installs as `brew-hooks`, never `brew` — shadowing the real brew
    # inside Homebrew's own bin would break the shim's own resolution.
    bin.install Dir["brew-hooks-*"].first => "brew-hooks"
  end

  def caveats
    <<~EOS
      Installed as `brew-hooks`. To intercept `brew` calls, place a shim
      earlier on PATH than #{opt_bin.parent} — e.g.:
        mkdir -p ~/.local/shims
        ln -sf #{opt_bin}/brew-hooks ~/.local/shims/brew

      Put the shim dir first in ~/.zshenv (covers all zsh invocations,
      including non-interactive) — see the project README for bash/fish/
      launchd coverage.
    EOS
  end

  test do
    # Without BREW_HOOKS_BREW the shim resolves the real brew and passes
    # trivial commands straight through.
    assert_match(/Homebrew/, shell_output("#{bin}/brew-hooks --version"))
  end
end
