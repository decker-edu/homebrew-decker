class DeckerFull < Formula
  desc "Decker plus all optional external tools (TeX Live, whisper, ...)"
  homepage "https://github.com/decker-edu/decker"
  url "https://github.com/decker-edu/decker/archive/refs/tags/v0.15.0-rc1.tar.gz"
  sha256 "06d6d470ae8a7d6e49f97af8d96e0a5828bd0753c3b1845ed4688576816c1601"
  version "0.15.0-rc1"
  license "GPL-3.0-or-later"

  # Everything the default tier pulls in (binary + common tools).
  depends_on "decker-edu/decker/decker"

  # Heavy tools, installed on both macOS and Linux.
  depends_on "texlive"     # embedded LaTeX (pdflatex)
  depends_on "whisper-cpp" # speech transcription (whisper-cli)

  # Google Chrome (PDF export) is only available as a cask on macOS.
  on_macos do
    depends_on cask: "google-chrome"
  end

  # Metapackage: the binary comes from decker-naked (via decker).
  def install
    (pkgshare/"README").write "decker-full is a metapackage; the binary is provided by decker-naked.\n"
  end

  def caveats
    <<~EOS
      One Decker helper is still not installable via Homebrew:
        * On Linux, PDF export needs a Chrome/Chromium install for
          headless rendering (no Homebrew cask exists there).
    EOS
  end

  test do
    assert_match "decker version", shell_output("decker version")
  end
end
