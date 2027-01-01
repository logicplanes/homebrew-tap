class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.5/kaeso-0.12.5-aarch64-apple-darwin.tar.gz"
      sha256 "69d526d97c55c80e142a2ddd785334d0111e41073fce2cb6bdb5a44f87c59f4b"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.5/kaeso-0.12.5-x86_64-apple-darwin.tar.gz"
      sha256 "10eb71b484e83daa4978ab54b6cb58cd87d34645579f2c402ee73a908bfcb7b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.5/kaeso-0.12.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "926708f6dee8609cc479f7ba2bd4d25719ad486544152af33baf1deccde5018f"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.5/kaeso-0.12.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "582305a1d7d1a8ad1b62ce61d36f44566d4027991d07eaf4b77403b40466a1f9"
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
