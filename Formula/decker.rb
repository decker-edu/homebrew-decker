class Decker < Formula
  desc "Markdown to reveal.js slide decks, HTML pages, and handouts"
  homepage "https://github.com/decker-edu/decker"
  url "https://github.com/decker-edu/decker/archive/refs/tags/v0.15.0-rc1.tar.gz"
  sha256 "06d6d470ae8a7d6e49f97af8d96e0a5828bd0753c3b1845ed4688576816c1601"
  version "0.15.0-rc1"
  license "GPL-3.0-or-later"

  # The binary itself.
  depends_on "decker-edu/decker/decker-naked"

  # External programs Decker shells out to for its common features
  # (see the "external-tools" section of Decker's default.yaml).
  depends_on "ffmpeg"   # video/audio processing and ffprobe
  depends_on "graphviz" # dot diagrams
  depends_on "gnuplot"  # gnuplot diagrams
  depends_on "plantuml" # plantuml diagrams
  depends_on "d2"       # d2 diagrams
  depends_on "pdf2svg"  # pdf-to-svg conversion
  depends_on "rsync"    # resource deployment
  depends_on "1jehuang/mmdr/mmdr" # mermaid diagram rendering

  # Metapackage: the binary comes from decker-naked.
  def install
    (pkgshare/"README").write "decker is a metapackage; the binary is provided by decker-naked.\n"
  end

  # These are optional and/or too heavy to force on this tier; the
  # decker-full formula pulls them in automatically.
  def caveats
    <<~EOS
      Some Decker features need extra tools that this tier does not
      install. Install them individually, or use the full tier
      (brew install decker-edu/decker/decker-full):
        * PDF export of decks needs Google Chrome:
            brew install --cask google-chrome
        * Rendering embedded LaTeX (pdflatex) needs a TeX distribution:
            brew install texlive
        * Speech transcription needs whisper.cpp (provides whisper-cli):
            brew install whisper-cpp
    EOS
  end

  test do
    assert_match "decker version", shell_output("decker version")
  end
end
