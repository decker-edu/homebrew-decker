# Decker Homebrew Tap

Homebrew formulae for [Decker](https://github.com/decker-edu/decker) — a
tool that turns Markdown into reveal.js slide decks, HTML pages, and
handouts.

The tap ships three install tiers, from smallest to largest:

| Formula        | Installs                                            |
| -------------- | --------------------------------------------------- |
| `decker-naked` | Just the Decker binary, no external tools           |
| `decker`       | Binary + the common tools (diagrams, mermaid, video)|
| `decker-full`  | Everything, including TeX Live and whisper.cpp      |

Each tier builds on the one above it, so `decker` pulls in the binary
from `decker-naked`, and `decker-full` pulls in `decker` plus the heavy
tools.

## Install

    brew install decker-edu/decker/decker        # recommended default
    brew install decker-edu/decker/decker-naked  # binary only
    brew install decker-edu/decker/decker-full   # everything

Or tap first, then install:

    brew tap decker-edu/decker
    brew install decker

## Upgrade

    brew upgrade decker

## Extra tools

The `decker` tier prints a caveats section listing the few remaining
optional tools (Google Chrome for PDF export, embedded LaTeX, speech
transcription). The `decker-full` tier installs TeX Live and
whisper.cpp for you and only leaves a Chrome/Chromium install on Linux
to you.

---

These formulae are generated automatically by Decker's release
workflow. Do not edit the files under `Formula/` or this file by hand.
