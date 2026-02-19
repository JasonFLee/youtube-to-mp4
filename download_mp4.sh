#!/bin/bash
# YouTube to MP4 Downloader
# Usage: ./download_mp4.sh <youtube_url>

URL="$1"
OUTPUT_DIR="./downloads"

mkdir -p "$OUTPUT_DIR"

if [ -z "$URL" ]; then
  echo "Usage: ./download_mp4.sh <youtube_url>"
  exit 1
fi

echo "Downloading as MP4..."
yt-dlp -f "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" -o "$OUTPUT_DIR/%(title)s.%(ext)s" "$URL"
echo "Done! Saved to $OUTPUT_DIR/"
