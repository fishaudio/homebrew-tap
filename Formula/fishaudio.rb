class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.0/fishaudio-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6982a2faeaaf7ad7b7a2fe47f12d36d4078bcec12ce9c463a7fc0616b51fec4a"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.0/fishaudio-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "eb059cd77e966829484cf8317bc4a47de01d77531876dc4a448f72f8d93d3914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.0/fishaudio-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "137edaeee90f61a343128aa8574dd12ef80d41f86f87a127d6f73a7fa88ea452"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.0/fishaudio-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e4a3cd758f063021ba2dc23abf3109c4e27ecab50ae2e9300c53b4571892aba"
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
