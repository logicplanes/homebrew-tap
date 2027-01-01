class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.6/kaeso-0.12.6-aarch64-apple-darwin.tar.gz"
      sha256 "c2ac8ee1068a669c4fb3dffc34b55821096fe56cd22c8da07c513039a92d8576"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.6/kaeso-0.12.6-x86_64-apple-darwin.tar.gz"
      sha256 "be8af68489c0ea4bd5a2838027000abb3dc0d1a48206bd953ebf11e3c27c5ac1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.6/kaeso-0.12.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "addb62e66b82aff4b9e425f0e26433d34d1596e08c509edf8ba3f6d9d7416cba"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.6/kaeso-0.12.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87e50c5b5b22d4b881d22dc26cac8c04f78b5eaff39aa620d02b9b05223472ba"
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
