class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.9/kaeso-0.12.9-aarch64-apple-darwin.tar.gz"
      sha256 "cedde8b8bb94dbc30ee992a464fc5f112c17383a86af3f91448a32e91c896553"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.9/kaeso-0.12.9-x86_64-apple-darwin.tar.gz"
      sha256 "5a53c55161e9ba4a4c19d47958fc8b86c7c0b1161f59ea734867a4970fd07a3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.9/kaeso-0.12.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89b6b3203fc2b60ad0404f71837536ce1fa288846beb87a688e63b0d5dac22b4"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.9/kaeso-0.12.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45ea4f6b2674de78ea1f2a1745f9176fc71b8d1b557e3e628085dd87f3e7f333"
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
