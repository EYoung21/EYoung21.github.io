#!/usr/bin/env bash
# Shows the GitHub Wrapped card on the profile README only in December and January.
# December: refresh the live card. Dec 31's run saves the year's final card,
# which stays up through January. February to November: a blank 1x1 image.
set -euo pipefail
cd "$(dirname "$0")"
month="${MONTH:-$(date -u +%m)}"
case "$month" in
  12)
    tmp="$(mktemp)"
    if curl -fsSL -m 60 -A "Mozilla/5.0" \
         "https://git-wrapped.com/api/github/wrapped-card?username=EYoung21&theme=0" -o "$tmp" \
       && file "$tmp" | grep -q "PNG image data, 1200 x 630"; then
      cp "$tmp" card.png
      echo "December: card refreshed"
    else
      echo "December: card download failed, keeping the current card"
    fi
    ;;
  01)
    echo "January: keeping the card saved on Dec 31"
    ;;
  *)
    cp blank.png card.png
    echo "Off season: card hidden"
    ;;
esac
