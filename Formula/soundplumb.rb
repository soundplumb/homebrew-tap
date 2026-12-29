class Soundplumb < Formula
  desc "Offline FMOD GUID-only reference and FSB5 bank auditor for Unity projects"
  homepage "https://soundplumb.mellowdata.net"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/soundplumb/soundplumb/releases/download/v#{version}/soundplumb-aarch64-apple-darwin.tar.gz"
      sha256 "2c4b33740e3105d34f7cac25c594f53ae1bea95c83fb94249fdeef547f90dd0e"
    else
      url "https://github.com/soundplumb/soundplumb/releases/download/v#{version}/soundplumb-x86_64-apple-darwin.tar.gz"
      sha256 "2fb33b59ae8ccc69f894e2eae34521477055dee6a0caed20a2eecfe5d94151eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/soundplumb/soundplumb/releases/download/v#{version}/soundplumb-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9390f1394b1efc2c413e1547016e0fa7b54ae60cbbd2e22e4af88023dde0045a"
    end
  end

  def install
    bin.install "soundplumb"
  end

  def caveats
    <<~EOS
      SoundPlumb is an unofficial third-party tool and is not affiliated with, endorsed by, or sponsored by Firelight Technologies Pty Ltd or Unity Technologies. FMOD and FMOD Studio are trademarks of Firelight Technologies Pty Ltd. Unity is a trademark or registered trademark of Unity Technologies.
    EOS
  end

  test do
    assert_match "soundplumb", shell_output("#{bin}/soundplumb --version")
  end
end
