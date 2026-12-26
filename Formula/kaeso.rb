class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.11.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.6/kaeso-0.11.6-aarch64-apple-darwin.tar.gz"
      sha256 "354bbce63110c27caf419d623e017d0dbdeb3220e52831f7d49691ed2e55bc57"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.6/kaeso-0.11.6-x86_64-apple-darwin.tar.gz"
      sha256 "1186383506831834446e44c92300d381bc7409893112515413d469bfa7f6785c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.6/kaeso-0.11.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2336a53da4223fee05391dba08c9231f41b2415c8522b238ba3fe8f19db163cb"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.11.6/kaeso-0.11.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98fdeed56e18c48e674423ad9241bc44cf270454e392a25642b318292c9001a5"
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
