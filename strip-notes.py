#!/usr/bin/env python3
# Removes the speaker notes from the built reveal decks in
# _site/content/material/slides, so that they cannot be read online (key "s" or
# the page source). content/material/slides/*.html, the decks for giving the
# lecture, stay untouched. Update.command runs this directly before uploading;
# an exit code != 0 aborts the upload.
import glob
import os
import re
import sys

SCRIPT = re.compile(r"(<script\b.*?</script\s*>)", re.S | re.I)
# (?<![\w-]) spares <aside class="footnotes">, the footnotes on the slides.
OPEN = r'<aside\b[^>]*\bclass="[^"]*(?<![\w-])notes(?![\w-])[^"]*"[^>]*>'
NOTES = re.compile(OPEN + r".*?</aside\s*>", re.S | re.I)
DATA_NOTES = re.compile(r'\sdata-notes="[^"]*"', re.I)
SECTION = re.compile(r"<section\b", re.I)


def strip(html, name):
    # Leave embedded JavaScript alone: reveal plugins contain the same character
    # sequence as a string.
    parts = SCRIPT.split(html)
    removed = 0
    for i in range(0, len(parts), 2):
        for note in NOTES.findall(parts[i]):
            if "<aside" in note[6:].lower():
                sys.exit(f"{name}: nested <aside> inside a note.")
        parts[i], n = NOTES.subn("", parts[i])
        removed += n
        parts[i], n = DATA_NOTES.subn("", parts[i])
        removed += n
        if re.search(OPEN, parts[i], re.I) or "data-notes=" in parts[i].lower():
            sys.exit(f"{name}: the notes could not be removed completely.")
    result = "".join(parts)
    if len(SECTION.findall(result)) != len(SECTION.findall(html)):
        sys.exit(f"{name}: the number of slides changed while removing notes.")
    return result, removed


def main():
    folder = sys.argv[1] if len(sys.argv) > 1 else "_site/content/material/slides"
    # A missing folder must not read as "no notes found": the upload would go
    # ahead with whatever decks ended up somewhere else.
    if not os.path.isdir(folder):
        sys.exit(f"{folder}: folder not found, so no notes were removed.")
    for path in sorted(glob.glob(os.path.join(folder, "*.html"))):
        name = os.path.basename(path)
        with open(path, encoding="utf-8") as f:
            html = f.read()
        result, removed = strip(html, name)
        if removed:
            tmp = path + ".tmp"
            with open(tmp, "w", encoding="utf-8") as f:
                f.write(result)
            os.replace(tmp, path)
        print(f"   • {name}: {removed} notes removed")


if __name__ == "__main__":
    main()
