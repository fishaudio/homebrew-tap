class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.2/fishaudio-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "6576a0bff2422b512832ef4687130a3ea11bc5bf5f3964a4204a9eaa42192002"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.2/fishaudio-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "00e863b216e6e4b699dede849a55c7329996c577b1cd42c3800d9e5bea09a6db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.2/fishaudio-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bebae4024f2d68470d52cd6c90972e04d37c4c3420407e01a2f9126b453350aa"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.2/fishaudio-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cf33ce38c16e1004800591c138ef7cc720f6f71df6afab99e61ddb4fd40ab8e"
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
