class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.3/fishaudio-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "0142415ee6b04eca348a076dce3ae42e630d9829b1ca5b9a38fed8366f38b87f"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.3/fishaudio-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "0886f6ed780bf2847e2e0d4ca87ea641c14b79231bc65da1f66279ef1031416a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.3/fishaudio-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ba9e80c2524fb35ecd9ee391fc8aa2ba558fe0834c38b5ede7df385d6e2f33b"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.3/fishaudio-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1af898f8dc71008369059afde3d3c0e4153f4937eabecf14e082c9556e50f1a6"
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
