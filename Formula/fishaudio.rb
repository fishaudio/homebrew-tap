class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.1/fishaudio-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5ca306306ec9b0e1238835543a163a9be42e4578091580b6ac4f0714c53c4e36"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.1/fishaudio-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "0d3288b4975d68bb1819ae9cd842697760862f8979e5405bf178c9b2f36f85d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.1/fishaudio-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12cbbd0d1218aa56868a6e2a038e53a3180a6504c96c7ba61731e6e9b81ad8b3"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.1/fishaudio-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c387f2825d1a2132d03e84343422427f531133b4e671b7dabf74c5c7eb9e0305"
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
