class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.3/fishaudio-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "70de90f4a266485604d65751d5e62e1b04e5342834510061fdf309ca385abd69"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.3/fishaudio-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "a02e60f5c5a90aab0a4018f2b9fdb49e163e9dc6dbda1e63c2ee123a5218229e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.3/fishaudio-v0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce70335d92094918fff8e3f1a2b132f5d09f906aae9a530d900aee2bfd8d3b59"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.3/fishaudio-v0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "993fbb8b1afc2671835a24de597d7ec1c17c11e3e552ac4a5a24a6dc39fe379a"
    end
  end

  def install
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
    bin.install "fishaudio"
    bin.install_symlink "fishaudio" => "fa"
    (share/"fishaudio").mkpath
    (share/"fishaudio/homebrew").write "managed by Homebrew\n"
  end

  test do
    assert_equal "fishaudio #{version}", shell_output("#{bin}/fa --version").strip
    assert_match "tts", shell_output("#{bin}/fishaudio api list --json")
  end
end
