---
name: openmontage
description: >-
  Make or remake videos with OpenMontage, an agent-run video production toolkit.
  Copies the hook, pacing and editing of a reference reel onto a new topic; also
  talking head edits, clip factory (long video to clips), podcast repurposing,
  translation and dubbing, animated explainers, documentary montage, screen demos.
  Use when the user sends a reel or video and wants a similar one on their topic,
  or asks for one of these video types. Free providers work with no API keys.
---

# OpenMontage

Installed at `$HOME/OpenMontage`: Python venv in `.venv`, Remotion project in `remotion-composer/`.

1. `cd "$HOME/OpenMontage"` and read `AGENT_GUIDE.md` in full before anything else; follow its routing rules. Pipelines are in `pipeline_defs/`, stage skills in `skills/`.
2. Run Python with `.venv/bin/python`.
3. Instagram, TikTok and YouTube are not reachable from this cloud environment: do not try to download a reel by URL. Ask the person to upload the video file and work from it.
4. API keys go in `.env`. Without keys, use the free local providers (Piper TTS, faster-whisper, Remotion, HyperFrames).
5. Renders land under `projects/`. Copy the finished video into the person's working directory and send it to them with SendUserFile.
