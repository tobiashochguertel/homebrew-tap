class BrewHooks < Formula
  desc "Pre/post hook mechanism for Homebrew via a fast brew PATH shim"
  homepage "https://github.com/tobiashochguertel/brew-hooks"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-arm64"
      sha256 "2b66a1358b139a918347eaf2767b60c5265e07d48a4ba4bddc80c73ad68f5348"
    end
    on_intel do
      url "https://github.com/tobiashochguertel/brew-hooks/releases/download/v0.0.1/brew-hooks-darwin-x64"
      sha256 "c56b4af384d2f3a559710eb058a3970662aa48bc1f696e1552cfec9b77e9f273"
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
