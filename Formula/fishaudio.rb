class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.3/fishaudio-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "0129f7485eeaa6caa2a1d34fbe348e17ff41e75b1d4a6e7c713d02474c879081"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.3/fishaudio-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "048ef8a44d62c5d0f68890776b302692d298e3b5fd9770146ace4a72ec3dd763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.3/fishaudio-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b351f55e47532b2ea558db039ecb7f71c50948269d1ee3d335ee3d1b8f44b2eb"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.3/fishaudio-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2b811485497b65855ae8d735b75e70320011e37fab93faa9664c94ba908a070"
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
