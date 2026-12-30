class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.7/fishaudio-v0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "a506780ed1634eeb64fe59a2bc8c968d707c7d025561a7611339026c9ed88c13"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.7/fishaudio-v0.5.7-x86_64-apple-darwin.tar.gz"
      sha256 "37ea634bcbf987d7bec90507e841f0dbade198fcf5f46124178af20c839ab902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.7/fishaudio-v0.5.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c5a8e372ede0a1c7998c6602fcf1706b9f429ba3c8192f6631470859bd557bc"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.7/fishaudio-v0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05a1cad7abe02e4b6e6826e9fb2adb47ec6dba3e6ccc097c5c5abdf1a17ad2ba"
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
