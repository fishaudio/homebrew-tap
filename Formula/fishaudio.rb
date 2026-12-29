class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.4/fishaudio-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "9d5653417d6b9ce2d37f45f8edb4bca355f6a904b09551bee706a16494336ffb"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.4/fishaudio-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "41a9b5cbc03b7de4c4e363152afcb7d36c348490b4847c3812c1adc8fccd7b2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.4/fishaudio-v0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c69209c22507768eb1e4909c2308e92305e2b26cac35b7bc5140606d43ead30"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.4/fishaudio-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5786628099ee592bb950aa56846f91831c17e605331fb87b37a6a4d30a546498"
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
