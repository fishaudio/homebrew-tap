class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.1/fishaudio-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "b4fc1cf6e7e74a6057c9c20efbcc49b5d9af118fd309edebd51a5d6780536fe9"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.1/fishaudio-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "7769585365d545b92389dab8eca0951164dab04afd939a1fc01841ed80d2a64c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.1/fishaudio-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ba2ec849159dbaa6053180d330e5c37656b51dfb0f5ebf82cf2e67a54788dbb"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.2.1/fishaudio-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e408a9d8ffc6119d8b754b4cb238d6891378aafac8d42d7509a84f69d50cbcc1"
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
