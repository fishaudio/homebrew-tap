class Fishaudio < Formula
  desc "Command-line client for Fish Audio"
  homepage "https://fish.audio/"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.0/fishaudio-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "78e1164659103bffb7a4ba1a052ad8bdb0dae252e0ae6f9b1ee01c324ff95ea3"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.0/fishaudio-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb807f593cfb42a6e1d514a8f76482242b5fdec2b11b52ec06661e8ed0277890"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.0/fishaudio-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa767143b89d18d107cc3ffcf6188f96133f9d204a8cfbe7e6fcdd7fa65152ad"
    end
    on_intel do
      url "https://github.com/fishaudio/fish-audio-cli/releases/download/v0.5.0/fishaudio-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "794cc7b7bc3c40285b3c6015b9b125780259aafc9a01c66268198ddeefdbeae0"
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
