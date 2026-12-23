class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.2/fishaudio-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "211829f7e9273c6e317e6bf73910c1a9ba437a9c69b7ea60aedab161836a0538"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.2/fishaudio-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "8be69e7a972cd62b5107a91fd530190847fe46f3f8c31abd43a4bdeb01e762b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.2/fishaudio-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9af8d7e21706dbf33dd2df123c3b3759845a5a77ea3a40a8c2eb290fbf3bd1dd"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.4.2/fishaudio-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1a549c998121972293b7dba604f4cf1290bdef4c1bb8932e75a2d975a2155aa"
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
