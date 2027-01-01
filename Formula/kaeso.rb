class Kaeso < Formula
  desc "One command for every Kaeso instance you use"
  homepage "https://kaeso.app"
  version "0.12.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.7/kaeso-0.12.7-aarch64-apple-darwin.tar.gz"
      sha256 "e6d2aec1eba32e8c8b9b39d944b5418a437d5bcab8c582c394a4a49b70d94b32"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.7/kaeso-0.12.7-x86_64-apple-darwin.tar.gz"
      sha256 "af66b13f69849086afc3785b37aacd809d10124dd00edc6f8a95343f83acfa35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.7/kaeso-0.12.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2a8264913be0e6bef36237e1a7449e11a6dd206f63bd69dd49368b9441b1f10"
    end
    on_intel do
      url "https://github.com/logicplanes/kaeso/releases/download/v0.12.7/kaeso-0.12.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db57632e06ea317bfbda251c88a6c617b93c1a699db736c41f28aa65a75a4be0"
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
