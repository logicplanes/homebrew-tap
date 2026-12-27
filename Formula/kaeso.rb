class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.11.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.9/kaeso-0.11.9-aarch64-apple-darwin.tar.gz"
      sha256 "f3260525d8a458756528d2f15ac67a47d87182b4b813f1dcb98dd2d089fe41ba"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.9/kaeso-0.11.9-x86_64-apple-darwin.tar.gz"
      sha256 "dc0909d3f7bcbbd6350753ef0cfb9fe829f77593f86375a05438cd975fbc294e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.9/kaeso-0.11.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bee6240a461faa740e3c1613c474a9d34d51f5f832cab10527fccd41dbbd57b"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.9/kaeso-0.11.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6221051122afa82011c249433b80a98bad0016e3bbb8a81bae7001b0c7fbaa83"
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
