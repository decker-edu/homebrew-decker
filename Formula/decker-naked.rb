class DeckerNaked < Formula
  desc "Decker binary only, without any external tools"
  homepage "https://github.com/decker-edu/decker"
  version "0.15.0-rc2"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/decker-edu/decker/releases/download/v0.15.0-rc2/decker-v0.15.0-rc2-macOS-ARM64"
      sha256 "22d07aa4e5bcb11c7c080aacd8894f130ca53b30e88de63ce79e3e46088c3274"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/decker-edu/decker/releases/download/v0.15.0-rc2/decker-v0.15.0-rc2-Linux-X64"
      sha256 "0cb35ca51ca751eb304c062cde8c516d124e8947d6b30230d508bda2e0755bca"
    end
  end

  def install
    bin.install Dir["*"].first => "decker"
  end

  def caveats
    <<~EOS
      This is the bare Decker binary with no external tools. Most
      features that shell out to other programs (diagrams, video,
      PDF export, LaTeX, transcription) will not work until you
      install those tools yourself, or install a fuller tier instead:
          brew install decker-edu/decker/decker       # common tools
          brew install decker-edu/decker/decker-full  # everything
    EOS
  end

  test do
    assert_match "decker version", shell_output("#{bin}/decker version")
  end
end
