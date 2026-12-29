class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.1/kaeso-0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "b5c6b5cdb466b4e8966709f2702f45e514de682660d4698300f59849971d0c54"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.1/kaeso-0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "334a8f0284bd6589700ff25b22380729d43339235fc78fc1c284bdf0251ef0fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.1/kaeso-0.12.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44ebe890e2a34226bd2f9c3a851bef40b0093990adfacee3d6f145cb947b7e18"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.1/kaeso-0.12.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1666a97ed0ac687883d63f2322bbb765a173e321c871929e4f96c970da231ae3"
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
