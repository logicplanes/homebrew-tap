class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.4/kaeso-0.12.4-aarch64-apple-darwin.tar.gz"
      sha256 "6a8612557305177d176b6b676814a16882d9e7fc4c535ca6ff0ba585d193e647"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.4/kaeso-0.12.4-x86_64-apple-darwin.tar.gz"
      sha256 "a323464767a542ff0c1c18a507bd42667a0a66c457b6f34ab7618e45ee2362cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.4/kaeso-0.12.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d48322658b93b3ccf0b7036e1d23d5e16d41f9bc66e27d89cfb8b936f5f70ec"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.4/kaeso-0.12.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "951e6f2bcd8ab9f6b726d4b3eb39540ca435f87920349a5b40dc3cce6accacd2"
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
