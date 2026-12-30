class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.2/kaeso-0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "e63b981c52b4e719a5402267d696894399797516f58c0f30b66dc02b5868dae2"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.2/kaeso-0.12.2-x86_64-apple-darwin.tar.gz"
      sha256 "ccde3ac659048f5529ef5db0dc32ca491f8e5c2e8a6278e9ae9923ab484bbf6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.2/kaeso-0.12.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a0a3ce9dc1f38dffc4ae297a0a36f35f7adf634c8a27038ac82e02e66bcf7c8"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.2/kaeso-0.12.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b06c9c1416297a0b46223cfeebfbeb32f544a4999dbd24f45cc7e49a7a31b080"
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
