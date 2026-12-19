class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.0/fishaudio-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a4536f8a61352ad8fcc0df4d69ca00df738a757c75e7208f4483b3131686ee0"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.0/fishaudio-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd56faa24c4987107c9c024269a91f09f5f5e71f21951ea65e9390a7b67051c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.0/fishaudio-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aeefa4ced41afb48bdcc72c4ecb0ad6630aad93e2c1f1b0957cc531769f2046"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.0/fishaudio-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43823d97ec0b84cb3aaeea31fdac313c90517ed6963be58579a1a25b3ee2cc4e"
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
