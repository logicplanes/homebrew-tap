class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.8/kaeso-0.12.8-aarch64-apple-darwin.tar.gz"
      sha256 "529e84608ce18419e10435bdcd69c2aad4462732aa92404b536e43a15a34de7b"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.8/kaeso-0.12.8-x86_64-apple-darwin.tar.gz"
      sha256 "d4964e2ac62be70aa870bc4daa80688ee9a0eaed6f32b061f52576c98765f6e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.8/kaeso-0.12.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc16e25c6ecc5f3b0bab6a397241900b85247afda7f66c003e0af7f1e2e791c5"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.8/kaeso-0.12.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "206d57dacbc931d094a398fc54207cef2503f634464da3cb5f52ed8441d77b6e"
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
