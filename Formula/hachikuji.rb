# Homebrew formula for the tap glpecile/homebrew-tap (file: Formula/hachikuji.rb).
# tools/release.sh fills in the version, URLs and checksums.
class Hachikuji < Formula
  desc "IDE-style completions for zsh and nushell that use almost no memory"
  homepage "https://github.com/glpecile/hachikuji"
  url "https://github.com/glpecile/hachikuji/releases/download/v1.1.2/hachikuji-1.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "2159b30188a316132100ab40e3c6db901edb78ffe9f1893298c69d457cf9d130"
  license "MIT"

  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/glpecile/hachikuji/releases/download/v1.1.2/hachikuji-1.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "c2ff921803af5c73799bb9bb51fe07f47b768caf55d28394323550139fbb0682"
    end
  end

  def install
    bin.install "bin/hachikuji"
    pkgshare.install Dir["share/hachikuji/*"]
  end

  def caveats
    <<~EOS
      Run `hachikuji init zsh` and add the line it prints to ~/.zshrc,
      before zsh-syntax-highlighting (which must load last).

      In nushell, save the config in an autoload folder:
        hachikuji init nu | save -f ($nu.user-autoload-dirs | first | path join hachikuji.nu)
    EOS
  end

  test do
    assert_match "source", shell_output("#{bin}/hachikuji init zsh")
    assert_match "count=", shell_output("#{bin}/hachikuji complete 'git chec'")
    assert_match "completer", shell_output("#{bin}/hachikuji init nu")
    assert_match "checkout", shell_output("#{bin}/hachikuji complete --nu '[\"git\",\"chec\"]'")
  end
end
