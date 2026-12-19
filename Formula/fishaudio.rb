class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.3.0/fishaudio-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7028a9e6a424398e29ec6fa0de1d46eaed934e530e7710ec535948680783dbc9"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.3.0/fishaudio-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b8b67128882ee8a5e445f47246ff7fe82526a3ced1163bcc0f1dd5035a97be2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.3.0/fishaudio-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90d60204113d5639c16ba07a8b17069dbb0cff73bf5e1cbe3ca0a6c597d31af3"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.3.0/fishaudio-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73180ec8954d47a472eeacb7423c89d496420570a8840de153bc45e7497bf709"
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
