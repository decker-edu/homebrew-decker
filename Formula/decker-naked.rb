class DeckerNaked < Formula
  desc "Decker binary only, without any external tools"
  homepage "https://github.com/decker-edu/decker"
  version "0.15.0-rc1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/decker-edu/decker/releases/download/v0.15.0-rc1/decker-v0.15.0-rc1-macOS-ARM64"
      sha256 "593223b0845c038ac6aabaa32293664a6f39d2105c844f84e8a9afde63b53b82"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/decker-edu/decker/releases/download/v0.15.0-rc1/decker-v0.15.0-rc1-Linux-X64"
      sha256 "a82b4a1435aaa8942d24581a78f4a7525b103de295206b3d0a6b4a2152e355d9"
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
