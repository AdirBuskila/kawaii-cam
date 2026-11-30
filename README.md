# kawaii-cam ♡

A webcam prank that pretends to be a boring motion-capture calibration tool.

Your friend sits down, follows four very serious on-screen instructions ("Open both hands", "Make a fist to each cheek"…), sees **MOTION CAPTURE COMPLETE** — and then gets a pink, heart-filled, cat-eared, blushing anime edit of themselves doing all of it, cut to music and ready to download.

Everything runs locally in the browser. No install, no backend, no build step — it is one `index.html`.

## Run it

The camera only works over `http://localhost`, not from a `file://` path, so serve the folder:

**Windows:** double-click `start.bat`.

**Anything else:**

```
python -m http.server 8791
```

then open <http://localhost:8791>, allow the camera, and press **BEGIN CALIBRATION**.

Needs Chrome or Edge and an internet connection on first load (the tracking models come from a CDN).

## How it works

| Stage | What happens |
| --- | --- |
| Capture | [MediaPipe](https://ai.google.dev/edge/mediapipe/solutions/guide) Hand Landmarker + Face Landmarker track 21 points per hand and a 478-point face mesh. Each pose is checked from finger extension and hand position relative to the face, then ~2 s of frames are recorded. |
| "Rendering" | MediaPipe's selfie segmenter cuts the person out of every recorded frame. |
| The reveal | A canvas renderer composites the cut-outs over a pink background with floating hearts, sparkles, cheek blush and cat ears pinned to the face mesh, boomerang-loops each clip, zooms on the beat and adds captions. |
| Export | `MediaRecorder` captures the canvas and the audio into `kawaii.mp4` (or `.webm` where mp4 is unavailable). |

## Soundtrack

No music is shipped. Out of the box it plays a small built-in synth jingle.

To use your own track, drop an mp3 next to `index.html` and point an entry of the `TRACKS` block at the top of the script to it:

```js
B: { label: "PROFILE B", file: "Tokyo.mp3", start: 18.18, bpm: 102, beats: 6 },
```

- `start` — second of the file where the video should begin (ideally on a beat)
- `bpm` — tempo, so the zoom punches land on the beat
- `beats` — beats per clip before cutting to the next pose

The "AUDIO FEEDBACK" dropdown on the start screen switches profiles without giving the joke away.

## Keys

| Key | Action |
| --- | --- |
| `Space` | Force the current pose through if detection is being stubborn |
| `R` | Restart |

A pose also relaxes by itself after 9 seconds and then only needs the hands in position.

## Tweaking

All in `index.html`:

- `STEPS` — the poses, their instructions and target positions
- `CAPTIONS` — the text shown over each clip
- `stickers()` — blush and cat ears
- `renderK()` — the whole reveal edit

## Privacy

Camera frames never leave the machine. The only network requests are for the fonts and the MediaPipe models.
