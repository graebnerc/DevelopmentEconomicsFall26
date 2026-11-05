#!/bin/bash
# PublishSlides.command
#
# Double-click this file to publish (or hide again) the lecture slides on the
# session pages of the course website.
#
# Two kinds of deck are supported, and the script picks automatically:
#
#   *.html  — a Quarto/reveal.js deck (rendered from the .qmd next to it).
#             Published as an embedded iframe plus a "open in a separate tab"
#             button and a callout explaining how to get a PDF out of it.
#             Takes precedence when both kinds exist for a session.
#
#   *.pdf   — a Keynote export. Published as a download link, as before.
#
# The deck is looked up in content/material/slides/ by its lecture number,
# e.g. session "07" matches DevEcon26_L07_Marxism.pdf and session "02"
# matches DevEcon26_L02_Measuring.html.
#
# Each session page carries a slides block delimited by a pair of markers:
#
#   <!-- slides: pending -->
#   *The slides will be made available here after the lecture.*
#   <!-- /slides -->
#
# Everything between the two markers is replaced on publish and restored on
# hide. Pages still in the old single-marker format (no <!-- /slides -->) are
# upgraded automatically the first time they are touched.
#
# Before running this for an HTML deck, render it:
#   quarto render content/material/slides/DevEcon26_LNN_Name.qmd
#
# After running this script, re-render and publish the site by double-clicking
# Update.command. Not by hand with `quarto publish netlify`: that would skip
# strip-notes.py and put the speaker notes online.

cd "$(dirname "$0")" || exit 1

MATERIAL="content/material"
SLIDES="$MATERIAL/slides"
PLACEHOLDER_TEXT='*The slides will be made available here after the lecture.*'

bold=$(tput bold 2>/dev/null); normal=$(tput sgr0 2>/dev/null)

finish() {
  echo
  echo "Press [Enter] to close this window."
  read -r _
  exit "${1:-0}"
}

if [ ! -d "$MATERIAL" ]; then
  echo "ERROR: $MATERIAL not found. Keep this script in the root of the course repository."
  finish 1
fi

# --- helpers ----------------------------------------------------------------

# page_for <NN> -> path of the session page carrying the slides marker
page_for() {
  local nn="$1" f
  for f in "$MATERIAL"/s_"$nn"_*.qmd; do
    [ -e "$f" ] || continue
    if grep -q '^<!-- slides: .* -->$' "$f"; then
      echo "$f"
      return 0
    fi
  done
  return 1
}

# deck_for <NN> -> file name of the deck of that session, HTML preferred.
# Prints nothing and returns 1 if there is none; prints all candidates and
# returns 2 if the choice is ambiguous.
deck_for() {
  local nn="$1" ext f
  local -a hits
  for ext in html pdf; do
    hits=()
    for f in "$SLIDES"/*L"$nn"*."$ext"; do
      [ -e "$f" ] || continue
      hits+=("$(basename "$f")")
    done
    if [ "${#hits[@]}" -gt 1 ]; then
      printf '%s\n' "${hits[@]}"
      return 2
    fi
    if [ "${#hits[@]}" -eq 1 ]; then
      echo "${hits[0]}"
      return 0
    fi
  done
  return 1
}

# stale_warning <deck file name> -> warn if the .qmd source is newer than it
stale_warning() {
  local deck="$1" src
  src="$SLIDES/${deck%.*}.qmd"
  [ -e "$src" ] || return 0
  if [ "$src" -nt "$SLIDES/$deck" ]; then
    echo "      ⚠ $src is newer than $deck — re-render the deck first."
  fi
}

# current_state <page> -> "pending" or the published deck name
current_state() {
  sed -n 's/^<!-- slides: \(.*\) -->$/\1/p' "$1" | head -1
}

# write_block <deck|pending> <destination file>
# Builds the replacement block, markers included.
write_block() {
  local what="$1" out="$2"

  if [ "$what" = "pending" ]; then
    {
      echo "<!-- slides: pending -->"
      echo "$PLACEHOLDER_TEXT"
      echo "<!-- /slides -->"
    } > "$out"
    return
  fi

  echo "<!-- slides: $what -->" > "$out"

  case "$what" in
    *.html)
      cat >> "$out" <<BLOCK
\`\`\`{=html}
<div class="container" style="position: relative;overflow: hidden;width: 100%;padding-top: 56.25%;">
<iframe src="slides/$what" style="position: absolute;top: 0;left: 0;bottom: 0;right: 0;width: 100%;height: 100%;" allowfullscreen loading="lazy"></iframe>
</div>
\`\`\`

[Open the slides in a separate tab](slides/$what){.btn .btn-primary target="_blank"}

::: {.callout-tip collapse="true"}
## Would you rather have a PDF?
Open the slides, click the ☰ button in the **top right** corner, and choose
**Tools → PDF Export Mode**. Then print the page (<kbd>Cmd</kbd>/<kbd>Ctrl</kbd> + <kbd>P</kbd>)
and save it as a PDF.
:::
BLOCK
      ;;
    *)
      echo "Click [here](slides/$what) to download the slides." >> "$out"
      ;;
  esac

  echo "<!-- /slides -->" >> "$out"
}

# set_marker <page> <deck|pending>
set_marker() {
  local page="$1" what="$2" tmp block hasclose
  tmp="$page.tmp.$$"
  block="$page.block.$$"

  # New-format pages carry a closing marker; only those in the legacy
  # single-marker format may fall back to "the next ## heading ends the block".
  # Without this distinction a published HTML block is cut short at the
  # "## Would you rather have a PDF?" heading inside its own callout, and the
  # remainder of that callout is left behind on the page.
  hasclose=0
  grep -q '^<!-- /slides -->$' "$page" && hasclose=1

  write_block "$what" "$block"

  awk -v blockfile="$block" -v hasclose="$hasclose" '
    BEGIN {
      while ((getline line < blockfile) > 0) block[++nb] = line
      close(blockfile)
    }
    /^<!-- slides: .* -->$/ && !done {
      for (i = 1; i <= nb; i++) print block[i]
      done = 1
      skipping = 1
      next
    }
    skipping {
      # New format: the closing marker ends the block, and nothing else does.
      if (hasclose == 1) {
        if ($0 == "<!-- /slides -->") skipping = 0
        next
      }
      # Legacy format: no closing marker, so the next heading ends the block.
      if ($0 ~ /^## /) { skipping = 0; print ""; print; next }
      next
    }
    { print }
  ' "$page" > "$tmp" && mv "$tmp" "$page"

  rm -f "$block"
}

# --- overview ---------------------------------------------------------------

echo
echo "${bold}Publish lecture slides — Development Economics${normal}"
echo

printf "%-10s %-38s %s\n" "SESSION" "PAGE" "SLIDES"
for page in "$MATERIAL"/s_*.qmd; do
  grep -q '^<!-- slides: .* -->$' "$page" || continue
  nn=$(basename "$page" | sed -n 's/^s_\([0-9][0-9]\)_.*/\1/p')
  state=$(current_state "$page")
  if [ "$state" = "pending" ]; then
    avail=$(deck_for "$nn"); rc=$?
    case "$rc" in
      0) case "$avail" in
           *.html) state="hidden (HTML deck ready: $avail)" ;;
           *)      state="hidden (PDF ready: $avail)" ;;
         esac ;;
      2) state="hidden (SEVERAL decks match — clean up $SLIDES)" ;;
      *) state="hidden (no deck found)" ;;
    esac
  else
    case "$state" in
      *.html) state="ONLINE (embedded): $state" ;;
      *)      state="ONLINE (download): $state" ;;
    esac
  fi
  printf "%-10s %-38s %s\n" "$nn" "$(basename "$page")" "$state"
done

echo
echo "Enter the session numbers whose slides should go online (e.g.: 01 04 07)."
echo "Prefix a number with a minus to take its slides offline again (e.g.: -07)."
echo
printf "Sessions: "
read -r INPUT

if [ -z "$INPUT" ]; then
  echo "Nothing entered — no changes made."
  finish 0
fi

# --- act --------------------------------------------------------------------

echo
changed=0
for token in $INPUT; do
  mode="publish"
  case "$token" in
    -*) mode="hide"; token="${token#-}" ;;
  esac
  case "$token" in
    [0-9]|[0-9][0-9]) nn=$(printf '%02d' "$((10#$token))") ;;
    *) echo "  ✗ '$token' is not a session number (use 01, 02, ...)"; continue ;;
  esac

  page=$(page_for "$nn")
  if [ -z "$page" ]; then
    echo "  ✗ Session $nn: no session page with a slides placeholder found."
    continue
  fi

  if [ "$mode" = "hide" ]; then
    set_marker "$page" "pending"
    echo "  ✓ Session $nn: slides taken offline ($(basename "$page"))"
    changed=1
    continue
  fi

  deck=$(deck_for "$nn"); rc=$?
  if [ "$rc" -eq 2 ]; then
    echo "  ✗ Session $nn: several decks of the same kind match '*L${nn}*':"
    printf '        %s\n' $deck
    echo "        Please clean up $SLIDES so that only one matches."
    continue
  fi
  if [ "$rc" -ne 0 ] || [ -z "$deck" ]; then
    echo "  ✗ Session $nn: no deck matching '*L${nn}*.html' or '*L${nn}*.pdf' in $SLIDES"
    continue
  fi

  set_marker "$page" "$deck"
  case "$deck" in
    *.html) echo "  ✓ Session $nn: slides embedded → $deck ($(basename "$page"))" ;;
    *)      echo "  ✓ Session $nn: slides online → $deck ($(basename "$page"))" ;;
  esac
  stale_warning "$deck"
  changed=1
done

if [ "$changed" -eq 1 ]; then
  echo
  echo "${bold}Done.${normal} Now build and publish the site: double-click Update.command"
  echo "(it also removes the speaker notes from the online slides)"
  echo "…and commit the changed .qmd files."
fi

finish 0
