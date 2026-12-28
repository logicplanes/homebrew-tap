class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.0/kaeso-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "8bc2ba83d0003d125ef4aa71318e01a41b5847ec6d644ad1f454b2e0ad8f2517"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.0/kaeso-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "7af378b42ed7f5f887155198ddc215b871953a363d372f8df7c7b6f6e9e2e3da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.0/kaeso-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00d686e34fc1fb04db00355489903fb71238a4ef2b67eda3384c72465a6c84d8"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.0/kaeso-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e513a1ebdaccb967e5f6bd5a9d0ddaa361cdeb0df9efa634394587b06422a13"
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
