class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.3/fishaudio-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "1027690946eeb02033bfaa6f6d63b6d0dd9f4bbef4995e0b0247cce8e0cdc41d"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.3/fishaudio-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "efe317d13fbd200ef54323c77cc5c28e67f74b41922cfec94db0de41bc7ba5ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.3/fishaudio-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8828fdeac235a7bb0f00cd80b328c70349c43eb67b7eaef22efd0d3ae76d4c61"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.3/fishaudio-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a7ccd9f5918f4cca30197ad01a2aa6db0b7c779cc939eb12389370d223abd79"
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
