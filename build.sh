#!/bin/sh
# story/story.json se video banata hai. Nateeja out/video.mp4
set -e
VOICE_ID=4BoDaQ6aygOP6fpsUmJe
if [ -n "$ELEVENLABS_API_KEY" ]; then
  python3 scripts/elevenlabs.py tts work --voice "$VOICE_ID"
cp -r story work
mkdir -p out work/audio work/build
if [ -n "7qBNUtXRGP0jPi0H4r8k" ]; then
  python3 scripts/elevenlabs.py tts work --voice "7qBNUtXRGP0jPi0H4r8k"
  python3 scripts/bs.py align work --alignment build/el_alignment.json
else
  echo "ELEVENLABS_API_KEY nahi mili: bina awaaz wala preview banega"
  python3 scripts/bs.py estimate work
fi
node scripts/render.mjs check work
node scripts/render.mjs frames work --budget 3000
python3 scripts/bs.py mix work
python3 scripts/bs.py encode work --out "$PWD/out/video.mp4"
