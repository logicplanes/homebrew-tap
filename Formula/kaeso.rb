class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.11.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.8/kaeso-0.11.8-aarch64-apple-darwin.tar.gz"
      sha256 "0c7c30b6679bab336e9a97a5b05b3e9607c2f87c566ac6ed4d927e6772670b33"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.8/kaeso-0.11.8-x86_64-apple-darwin.tar.gz"
      sha256 "07ec96c4dacbf39770225a8d832d0544ffccefdb4d98cd0657cf1fccb652a767"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.8/kaeso-0.11.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "662bb5f4f4177e995d24cce08974c90dbb9a99379dcaa484671ecb535ae9dd86"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.8/kaeso-0.11.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee3ba6288dc6085becf7c735b94ebf2d1da38e21996dc826e73a4fcab143d3ad"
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
