class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.6/fishaudio-v0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "f0e432978670253a7314449a1d1cc66ef385329ebeef3bb493e6fc73703afec8"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.6/fishaudio-v0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "36fed182c777732fa13ccc92f31c28fc210c8272afddc1d75ddaba7ed55f6f53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.6/fishaudio-v0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7981f9910e1d41a059d716b0193503a8db861d4d51181a556eda44c0dcd3e70f"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.6/fishaudio-v0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f92b8d084f787d4aabe47148ba2d4df1269204a616b8951a3352ce45e9e634ef"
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
