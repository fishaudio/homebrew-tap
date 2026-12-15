class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.2/fishaudio-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "16c1a930eb14f8c49d0412282cfb22c9e87fdb5863e09c4aa30b221b971b3589"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.2/fishaudio-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "8f55efbdbbf8be92d2bce1f8b8ab1051dd03d384da06b3d566706bc37e48a66d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.2/fishaudio-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c24908418b10a02532c6bad57bc8103debdc55b74421a416888bdfb9c80bd04a"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.1.2/fishaudio-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b92eece1eff75db4333d0ab1858359b0fb4fdf7214c9fa004efe9adc41d0aece"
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
