class Decker < Formula
  desc "Markdown to reveal.js slide decks, HTML pages, and handouts"
  homepage "https://github.com/decker-edu/decker"
  version "0.14.0-rc3"
  license "GPL-3.0-or-later"

  # External programs Decker shells out to for full functionality
  # (see the "external-tools" section of Decker's default.yaml).
  depends_on "ffmpeg"   # video/audio processing and ffprobe
  depends_on "graphviz" # dot diagrams
  depends_on "gnuplot"  # gnuplot diagrams
  depends_on "plantuml" # plantuml diagrams
  depends_on "d2"       # d2 diagrams
  depends_on "pdf2svg"  # pdf-to-svg conversion
  depends_on "rsync"    # resource deployment

  on_macos do
    on_arm do
      url "https://github.com/decker-edu/decker/releases/download/v0.14.0-rc3/decker-v0.14.0-rc3-macOS-ARM64"
      sha256 "367a0af8e7dafc44ad6b1a321f3edf863fc9d602315578687621360946efaad0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/decker-edu/decker/releases/download/v0.14.0-rc3/decker-v0.14.0-rc3-Linux-X64"
      sha256 "09c5ecf708f2085a2f35705f9dffc83df78c146a3ca97c751827357771d5d1b3"
    end
  end

  def install
    bin.install Dir["*"].first => "decker"
  end

  # These are optional and/or too heavy to force on every user, so
  # they are documented rather than declared as hard dependencies.
  def caveats
    <<~EOS
      Some Decker features need extra tools that are not installed automatically:
        * PDF export of decks needs Google Chrome:
            brew install --cask google-chrome
        * Rendering embedded LaTeX (pdflatex) needs a TeX distribution:
            brew install --cask basictex
        * Mermaid diagrams need the mermaid CLI (mmdc):
            npm install -g @mermaid-js/mermaid-cli
        * Speech transcription needs whisper.cpp (provides whisper-cli):
            brew install whisper-cpp
    EOS
  end

  test do
    assert_match "decker version", shell_output("#{bin}/decker version")
  end
end
