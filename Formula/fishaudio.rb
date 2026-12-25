class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.1/fishaudio-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "bd61c6fb508de8f82c045717b421510ed653e35b14c4295e286070d7963b58b8"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.1/fishaudio-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "916b7dd6158bf3e27f601e1a81809e80db4d67babf39a4bb39ab4f70cf053200"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.1/fishaudio-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0096f98a5fb9cd055292cec74636e9ca6357d1fe305c1ecdd4610e251a8b4846"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.1/fishaudio-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3441cf0571815a6a54774158e20ad7e5844ef4a618dbb3be52a09524de58529"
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
