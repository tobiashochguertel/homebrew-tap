class BrewHooks < Formula
  desc "Pre/post hook mechanism for Homebrew via a fast brew PATH shim"
  homepage "https://github.com/tobiashochguertel/brew-hooks"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-arm64"
      sha256 "81a746715dda195315153b076d29b0a19a07869f022c3ce034da0c2428a8312f"
    end
    on_intel do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-x64"
      sha256 "a9a9929be5efa91781906157a6367210dc62a13597cf2d670852be259d8798a5"
    end
  end
  on_linux do
    url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-linux-x64"
    sha256 "b21972552d305f7508034d1b1090feccfcd86bec8b520e5729dc70303cd378c5"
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
