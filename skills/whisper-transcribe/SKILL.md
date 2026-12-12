---
name: whisper-transcribe
description: >-
  Free local speech-to-text with Whisper (whisper-ctranslate2 on faster-whisper):
  transcripts, subtitles (srt, vtt) and word-level timestamps for any audio or video
  file, in many languages including Russian. Use when the user wants a transcript,
  subtitles, captions or the timing of what is said in a file.
---

# Whisper transcription

Command (installed in `~/.local/bin`):

`whisper-ctranslate2 FILE --model large-v3 --word_timestamps True --output_format all --output_dir OUT`

- Add `--language ru` (or another code) when the language is known.
- This machine has no GPU: `large-v3` is the most accurate but slow on long files;
  use `medium` or `small` for quick drafts.
- Models download from Hugging Face on first use.
- `json` output has `segments[].words[]` with `start`/`end` in seconds; `srt`/`vtt` are subtitles.
- Write outputs to the person's working directory and send them with SendUserFile.
