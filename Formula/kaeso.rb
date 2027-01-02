class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.10/kaeso-0.12.10-aarch64-apple-darwin.tar.gz"
      sha256 "567dc64af641c40501770000075241c3dc6462b448107fea359fc50682d11124"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.10/kaeso-0.12.10-x86_64-apple-darwin.tar.gz"
      sha256 "aae42d1fff1174e2b0b5c44b30cb5986d4ad0c0b51976e46a1f1a46de955bd2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.10/kaeso-0.12.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a135b23ec0d67b0b0c8d16738ec0f94c15852c583f9e2454ebb478303d79d61"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.10/kaeso-0.12.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af937dc8219fb67ba1d2ebbe5dcf7a9c83838dd3baf3b0a437cd71fdf6b8e5ba"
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
