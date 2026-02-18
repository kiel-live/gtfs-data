#! /bin/bash

set -e

FEED=$1

if [ -z "$FEED" ]; then
  echo "❌ Error: No feed name provided"
  echo "📝 Usage: $0 <feed-name>"
  exit 1
fi

FEED_DIR="./feeds/$FEED/gtfs"

if [ ! -d "$FEED_DIR" ]; then
  echo "❌ Error: Feed directory '$FEED_DIR' does not exist"
  exit 1
fi

echo "🚀 Building GTFS feed: $FEED"

OLD_PWD=$(pwd)
cd "$FEED_DIR"

zip -q -r "$OLD_PWD/$FEED.zip" ./*.txt

cd "$OLD_PWD"

FILE_SIZE=$(du -h "$FEED.zip" | cut -f1)
echo "✅ Success! Output file: $FEED.zip ($FILE_SIZE)"
