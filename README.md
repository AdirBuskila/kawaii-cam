# kawaii-cam ♡

A webcam prank that pretends to be a boring motion-capture calibration tool.

Your friend sits down, follows four very serious on-screen instructions ("Open both hands", "Make a fist to each cheek"…), sees **MOTION CAPTURE COMPLETE** — and then gets a pink, heart-filled, cat-eared, blushing anime edit of themselves doing all of it, cut to music and ready to download.

Everything runs locally in the browser. No install, no backend, no build step — it is one `index.html`.

## Try it live

**<https://adirbuskila.github.io/kawaii-cam/>** — open it in Chrome or Edge, allow the camera, sit your friend down.

## Run it locally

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
| Guide | Each step shows an upper-body pose diagram, a short checklist, and the required hand shape (open palm or fist) drawn inside the on-camera targets. |
| Capture | [MediaPipe](https://ai.google.dev/edge/mediapipe/solutions/guide) Hand Landmarker + Face Landmarker track 21 points per hand and a 478-point face mesh. Each pose is checked from finger extension and hand position relative to the face, then ~2 s of frames are recorded. |
| "Rendering" | MediaPipe's selfie segmenter cuts the person out of every recorded frame. |
| The reveal | A canvas renderer composites the cut-outs over a pink background with floating hearts, sparkles, cheek blush and cat ears pinned to the face mesh, boomerang-loops each clip, zooms on the beat and adds captions. |
| Export | `MediaRecorder` captures the canvas and the audio into `kawaii.mp4` (or `.webm` where mp4 is unavailable). |

## Soundtrack

Three profiles, picked from the deliberately boring "AUDIO FEEDBACK" dropdown on the start screen (it never shows a song name, so the joke stays hidden):

| Profile | Plays | Starts at | Cuts |
| --- | --- | --- | --- |
| A | `FNAF SISTER LOCATION Song by JT Music - Join Us For A Bite [SFM].mp3` | 2:42 | every 4 beats, 86 BPM |
| **B (default)** | `Tokyo.mp3` | 0:18 | every 6 beats, 102 BPM |
| C | built-in synth jingle, no file needed | — | every 8 beats, 128 BPM |

Both mp3s sit next to `index.html`, so it works straight after cloning. The dropdown shows `· OK` when the profile's file is found and `· FILE MISSING` if it is not, in which case the synth plays instead.

To use your own track, drop an mp3 in the folder and edit an entry of the `TRACKS` block at the top of the script:

```js
B: { label: "PROFILE B", file: "Tokyo.mp3", start: 18.18, bpm: 102, beats: 6 },
```

- `start` — second of the file where the video should begin (ideally on a beat)
- `bpm` — tempo, so the zoom punches land on the beat
- `beats` — beats per clip before cutting to the next pose

The music belongs to its respective artists and is included only so the project runs out of the box.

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
