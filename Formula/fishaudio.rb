class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.4/fishaudio-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "25c0c2d6da003accf6353da2e6332394f50f346f50afa40dece85aec88f40139"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.4/fishaudio-v0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "99d7dd7768e1fa6f95ebcf6ff08e7d7776ad4a2a62b415a828faea0e0387e528"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.4/fishaudio-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b4f1631b1bddd80d0ceb34a8b8a0c67916d66e73d131a4af83159ac664f23fe"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.4/fishaudio-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c08086d7d2f3fa6d011784fb653d321b2465c325f729f9126c5d19617ec9fa6a"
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
