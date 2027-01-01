class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.8/fishaudio-v0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "dcd8dc9caaaa15fcdf1d75f665e3f85c45dd174ee90ded054cc2e85462118dd1"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.8/fishaudio-v0.5.8-x86_64-apple-darwin.tar.gz"
      sha256 "2d3e034ade7c6a573db694e6a1986bc728fdf604a275327f39313ddbff49f025"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.8/fishaudio-v0.5.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81605b26d95408c98d6e8a3be1ef692bd7bc682b015c479fd4c77f3c6b0feabe"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.8/fishaudio-v0.5.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5073ba05e83b3b232849eb7850c349011266fb062ed127bd2b73e5999f35dbd"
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
