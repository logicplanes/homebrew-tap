class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.11.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.7/kaeso-0.11.7-aarch64-apple-darwin.tar.gz"
      sha256 "28dded7f1f07de1779cced49d1d5b77c238c23a255b0c75c053f816fd659fec2"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.7/kaeso-0.11.7-x86_64-apple-darwin.tar.gz"
      sha256 "c108afa018969b2ebed583e5a3f82b353ff36c14f86de6e29f66207df7642d7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.7/kaeso-0.11.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f476eef5a153eecf385403f0ae472a3af8811a995bdf754c536179b900297509"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.7/kaeso-0.11.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a81b72781a13f30a1a652342ce1ccf6df08022b5f617fee8a95443b7b025125a"
    end
  end

  def install
    bin.install "kaeso"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/kaeso.bash" => "kaeso"
    zsh_completion.install "completions/_kaeso"
    fish_completion.install "completions/kaeso.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kaeso --version")
  end
end
