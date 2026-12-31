class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.3/kaeso-0.12.3-aarch64-apple-darwin.tar.gz"
      sha256 "3e3c32fb7348795f9aa999d8eda6b71fdd21a6871c3faa1dc442f461a69ada7a"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.3/kaeso-0.12.3-x86_64-apple-darwin.tar.gz"
      sha256 "8fe54f8c809d7a3c17f0671f89c5ec4f763344c37afc6897042d880902a279dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.3/kaeso-0.12.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3e71f5495e4feb271a327f7452ff980b65ae3b2e7dc6c3f355c0f8b085639f1"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.3/kaeso-0.12.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7402c07e43d14e480e1032b0dbf4a62c9b7b42df664e35628c77b4cd7190acce"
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
