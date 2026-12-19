class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.2/fishaudio-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "2dafb611c321ef9388977ee27db71113dca6d3f177d1b84359eb656fc454b988"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.2/fishaudio-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "c531e965a3721274f9dd54a0a31eab203876dadb0c3adfb70b606f6d5a7f5bf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.2/fishaudio-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9ffe1ff393608ab1eb9eb4f427e3384b25347adbcd30e452d1f8b89c1090e61"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.2/fishaudio-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "258c5882b2d8bc53052dd75ea5e0bd67ca241e629046949a67aa970c488d85dc"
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
