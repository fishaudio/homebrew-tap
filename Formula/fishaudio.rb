class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.5/fishaudio-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "4ee3cf812b43037804bab2157c42ee05d0f0ac8b7976c276c01dcb2b8cecc44c"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.5/fishaudio-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "d4b5dafb16e5c1a348d521bac2efc7b180ad2d095b2ae516b891222a2fc7cf60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.5/fishaudio-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "058a4bc642fb840ddaff0573ed8f1745b63691407dd6ded16858647de8ae7d41"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.5/fishaudio-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cc8c798f3dbe47f688f3e6cf5d3eabdcb7dc54ed4a80488e22219e825d0d897"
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
